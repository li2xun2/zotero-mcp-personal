# Zotero MCP Personal

面向个人研究者的 Zotero + 本地 MCP 快速工作流。目标是把“找文献 → 筛选 → 入库 → 阅读 → 证据表 → 写作 → 引用核对”放在一个可复制的本地闭环里。

本仓库是**配置、skills、脚本和文档**的集合，不是 Zotero 客户端或 MCP server 的 fork。MCP 由 [LLM for Zotero](https://github.com/yilewang/llm-for-zotero) 插件内置提供，本仓库不打包插件二进制。

团队自部署版本见 [zotero-team-server](https://github.com/li2xun2/zotero-team-server)。

## 适合谁

- 个人读论文、做文献综述、写毕业论文/期刊论文；
- 使用官方 Zotero 桌面客户端；
- 希望 Antigravity、T3 Code、DSH、Codex 等客户端共享同一个本地 MCP；
- 希望数据留在自己电脑上，不需要自建服务器。

## 工作流用到的插件

测试版本见 [`plugin-versions.json`](plugin-versions.json)。插件请从上游安装，本仓库不分发 XPI。

| 插件 | 作用 |
|---|---|
| LLM for Zotero | AI 阅读、Agent、内置 MCP、MinerU |
| Better Notes for Zotero | 笔记、模板、导出 |
| Better BibTeX for Zotero | 稳定 citation key、BibTeX、LaTeX/Overleaf |
| Translate for Zotero | PDF/选段翻译，可接 OpenAI 兼容后端 |
| Ethereal Style | 阅读进度、状态列、关系图谱 |

## 快速开始

1. 安装 Zotero（测试版本：10.0.6）和上面的插件，检查插件兼容范围。
2. 在 Zotero 中启用本地 HTTP API 和 LLM for Zotero 的 MCP server；确认端口与 bearer token。
3. 选择并配置一个 MCP 客户端，示例见 [`examples/`](examples/) 和 [`docs/clients.md`](docs/clients.md)。
4. 把 skills 复制到 Zotero 数据目录的 `llm-for-zotero/skills/`，或运行：

```powershell
.\scripts\sync_skill.ps1
```

5. 打开 Zotero，验证：

```powershell
python .\scripts\check_zotero_mcp.py --library-id 1
```

6. 在 Zotero 左侧选中 **我的文库**，让 Agent 通过 MCP 检索、阅读和写笔记。

## 高效论文流程

完整步骤、提示词和安全规则见 [`docs/research-paper-workflow.md`](docs/research-paper-workflow.md)。

核心流程：

1. 明确研究问题、目标会议和贡献；
2. 用 `literature_search` 检索 OpenAlex / arXiv / Europe PMC；
3. 先给候选，去重并确认，再导入 Zotero；
4. 用 `paper_read` 读正文，用 `note_write` 写阅读笔记；
5. 建立“论点—证据—页码—原文摘录”的证据表；
6. 按证据表分节写草稿，缺证据标 `[NEED SOURCE]`；
7. 用 `library_cite` 核对引用，再交给编辑器定稿。

## MCP 品类

按能力而不是按客户端分类，详见 [`docs/mcp-categories.md`](docs/mcp-categories.md)。当前包含 Zotero、文献发现、PDF 解析、写作/引用和客户端配置适配。

## 全文优先

分类完成不等于全文齐全。整理后要逐篇检查 PDF，而不是只看题录：

- 用 `library_search` 的 `hasPdf:false` 审计目标集合；
- 用 Zotero Find Available PDF、Unpaywall、OpenAlex、arXiv、作者主页、机构库、会议官网和学校图书馆查找合法全文；
- 找到后挂到原条目，不重复创建文献；
- 在写作前把全文覆盖率补齐。

流程见 [`docs/fulltext-acquisition.md`](docs/fulltext-acquisition.md)，Agent 规则见 [`skills/full-text-acquisition.md`](skills/full-text-acquisition.md)。

## 推荐的 MCP 模式

- 日常阅读：`core,literature`（只读）；
- 需要导入、打标签、建集合时：`core,literature,write`；
- 本地 token 保存在 Zotero 插件偏好项中，不进入仓库；
- 客户端配置只放 URL 和 `${ZOTERO_MCP_TOKEN}` 环境变量占位符。

脚本 [`scripts/set_mcp_mode.ps1`](scripts/set_mcp_mode.ps1) 可以在只读和写入模式之间切换。

## 客户端示例

- [Antigravity](examples/antigravity-mcp.json)
- [T3 Code](examples/t3code-mcp.json)
- [DSH](examples/dsh-zotero-mcp.yaml)
- [Codex 和其他客户端说明](docs/clients.md)

## 仓库内容

```text
docs/       工作流、客户端配置和说明
skills/     Zotero Agent 使用的可复制 skills
examples/   Antigravity / T3 Code / DSH 的 MCP 配置示例
scripts/    健康检查、技能同步、PDF 类型修复和只读/写入切换
plugin-versions.json  测试版本和上游来源
```

## 安全

- 不要提交 bearer token、API key、`prefs.js`、`zotero.sqlite`、插件 XPI 或日志。
- 客户端配置中的 token 使用 `<ZOTERO_MCP_TOKEN>` 或 `${ZOTERO_MCP_TOKEN}` 占位符。
- 不要把个人论文、阅读笔记、评测数据放进本仓库。
- 公开仓库不包含个人姓名、邮箱、内网地址或公司域名。

## 上游与许可

本仓库内容使用 MIT License。Zotero 和各插件遵循各自上游许可；本仓库仅提供文档、配置模板、skills 和脚本，不重新分发第三方二进制。详见 [`UPSTREAM.md`](UPSTREAM.md)。
