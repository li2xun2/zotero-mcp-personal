# MCP categories and profiles

建议按“能力和数据源”分类，而不是为每个客户端做一个完全独立的 MCP server。客户端只是配置适配。

| 品类 | 覆盖能力 | 当前来源 |
|---|---|---|
| Zotero MCP | 个人库检索、读 PDF、笔记、引用、导入 | LLM-for-Zotero 内置本地 MCP |
| Literature search | OpenAlex / arXiv / Europe PMC 发现 | Zotero `literature_search`；Antigravity 可配合 `scientific-literature` |
| PDF / extraction | PDF 正文解析、MinerU | LLM-for-Zotero / MinerU |
| Writing / citation | 证据表、提纲、分节写作、引用核对 | 本仓库 `skills/` |
| Client adapters | Antigravity、T3 Code、DSH、Codex | `examples/`、`docs/clients.md` |

## Deployment profiles

| Profile | Library | MCP location |
|---|---|---|
| Personal | My Library (`libraryID=1`) | 本机 `127.0.0.1` |
| Team-local (other repo) | Team/shared library | 每台工作站本机 |
| Team-central (optional) | Team/shared library | 服务端 MCP + 鉴权 |

个人版不需要自建 Zotero 服务端。团队版见 [zotero-team-server](https://github.com/li2xun2/zotero-team-server)。

## 为什么不做成很多个客户端项目

- Antigravity、T3 Code、DSH、Codex 只是 MCP 客户端，配置格式不同；
- 同一套 Zotero MCP 可以服务这些客户端；
- 把客户端拆成独立 server 会造成 token、版本和文档的重复维护；
- 需要扩展时，优先新增**能力品类**，例如 literature、PDF、writing，而不是按客户端复制。
