# 配置示例

这些示例都不包含真实 token。把 `ZOTERO_MCP_TOKEN` 或 `<ZOTERO_MCP_TOKEN>` 替换为本机 Zotero 插件中生成的 bearer token。

## Antigravity

把 `antigravity-mcp.json` 里的 `zotero` 条目合并进用户目录的 `mcp_config.json`，不要覆盖其他 MCP。

## T3 Code

把 `t3code-mcp.json` 的 `mcpServers` 合并到 `~/.t3/userdata/settings.json`。T3 Code 支持 `${ZOTERO_MCP_TOKEN}` 环境变量插值；不要直接把 token 写进 settings.json。

## DSH

`dsh-zotero-mcp.yaml` 是一个 **DSH 配置型 bundle 的 `cordis.patch.yml`**，不是 profile 的直接覆盖文件。把它放进带 `package.json` 和 `dsh.bundle.patch` 的 bundle，然后用 DSH 的 **Plugins → Add plugin / `plugin_manager install_bundle`** 安装。

token 不写进这个 YAML，而是存进 DSH 本地凭据库的 `ZOTERO_MCP_TOKEN`，配置里用 `${credential:ZOTERO_MCP_TOKEN}` 引用。安装后新开 DSH session；工具会以 `mcp__zotero__*` 出现。

## Codex

优先使用 LLM for Zotero 设置中的 MCP 配置安装/更新功能；然后运行 `codex login`。

## 说明

MCP 端口、URL 和 token 以 Zotero 插件设置和本机 prefs 为准。修改后需要重新连接或新开 agent session。
