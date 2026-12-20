# Skills

这些 Markdown 文件可复制到 Zotero 数据目录的 `llm-for-zotero/skills/`，供 Zotero Agent 使用：

- `personal-library-ai-workflow.md`：我的文库检索、导入、阅读笔记、证据表和引用核对；
- `paper-writing-workflow.md`：基于 Zotero 证据的论文写作和审稿流程；
- `full-text-acquisition.md`：全文优先，审计缺失 PDF、查找合法开放获取版本并挂载到原条目。

## 安装

```powershell
# 找到 Zotero 数据目录，例如 <USERPROFILE>\Zotero
.\scripts\sync_skill.ps1 -ZoteroDataDir "<ZOTERO_DATA_DIR>"
```

重启 Zotero 或新开 Agent 会话后生效。

## 注意

- skills 是给 Agent 的流程说明，不是 MCP 服务本身。
- 所有 citation key、DOI 和页码必须来自真实 Zotero 条目。
- 不要删除插件生成的 `Addon Item` 或 reading-time 笔记。
- 不要将个人 token、数据或论文草稿写入仓库。
