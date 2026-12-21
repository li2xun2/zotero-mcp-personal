# MCP 客户端配置

统一端点：

```text
http://127.0.0.1:52777/llm-for-zotero/mcp
```

具体端口以 Zotero 插件设置和本机 `prefs.js` 为准。MCP 只在 Zotero 运行、LLM for Zotero 启用 MCP、bearer token 有效时可用。

## 取 token

从 Zotero 的 **LLM for Zotero → Agent / MCP 设置**中复制 token。不要把它写进仓库、issue、聊天或截图。

- Antigravity 的 JSON 不支持通用环境变量插值时，使用本地占位替换，不要提交真实 token；
- T3 Code 使用 `${ZOTERO_MCP_TOKEN}` 环境变量；
- DSH/Codex 优先使用插件自动写入的配置。

## Antigravity

把 [`examples/antigravity-mcp.json`](../examples/antigravity-mcp.json) 中 `zotero` 条目合并到用户目录的 `mcp_config.json`，不要覆盖已有的其他 MCP 服务。真实 token 只留在本机配置或本地环境变量中。

## T3 Code

配置文件：

```text
~/.t3/userdata/settings.json
```

把 [`examples/t3code-mcp.json`](../examples/t3code-mcp.json) 的 `mcpServers` 合并进去。token 用环境变量：

```powershell
# Windows：设置用户环境变量后重启 T3 Code 服务
setx ZOTERO_MCP_TOKEN "<ZOTERO_MCP_TOKEN>"
t3 service restart
```

T3 Code 后台服务运行在哪个环境，就读取哪个环境的变量。保存配置后，**新开 thread 或新 agent session** 才会拿到新 MCP。

如果 T3 Code 使用手动 `t3 serve --lan`，请确认它同样继承了 `ZOTERO_MCP_TOKEN`；服务模式可通过 `t3 up --lan` 恢复局域网访问。

## DSH

使用 [`examples/dsh-zotero-mcp.yaml`](../examples/dsh-zotero-mcp.yaml) 作为配置型 bundle 的 `cordis.patch.yml`。不要手动改 profile 的 `package.json` 或顶层配置，直接用 DSH 的 **Plugins → Add plugin** 或 `plugin_manager install_bundle` 安装 bundle。

token 存进 DSH 本地凭据库的 `ZOTERO_MCP_TOKEN`，配置用 `${credential:ZOTERO_MCP_TOKEN}` 引用，并设置 `expandTemplates: true`。安装后**新开 DSH session**；如果 Zotero 当时没启动，`failOnStartupError: false` 会允许 DSH 启动并在 Zotero 启动后重连。

## Codex

优先使用 LLM for Zotero 设置里的“安装/更新 Codex MCP 配置”功能，把同一个 URL 和 token 写入 Codex 的 MCP 配置。Codex CLI 需先完成登录：

```powershell
codex login
```

## 只读和写入模式

默认建议使用只读工具组 `core,literature`。

需要导入、打标签、建集合或写笔记时，再开启 `core,literature,write`。切换后客户端需要新开 agent session 才能刷新工具列表。

## 安全

- MCP 只监听本地 `127.0.0.1`，不要直接暴露到公网。
- 不要把 bearer token 写入公开仓库。
- 不要把个人论文、笔记、数据库或日志复制到仓库。
- 团队自部署方案以及数据治理请见 `zotero-team-server` 仓库。
