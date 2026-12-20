# Scripts

这些脚本面向本机 Zotero profile，不会打印 bearer token。

- `check_zotero_mcp.py`：检查 Zotero MCP、插件、工具和 PDF contentType；个人库默认 `--library-id 1`。
- `repair_pdf_content_types.py`：修复 PDF 附件缺失 `contentType`；先 `--dry-run`。
- `sync_skill.ps1`：把 skills 复制到 Zotero 数据目录。
- `set_mcp_mode.ps1`：切换只读/写入工具组并重启 Zotero。

```powershell
python .\scripts\check_zotero_mcp.py
python .\scripts\repair_pdf_content_types.py --dry-run
powershell -ExecutionPolicy Bypass -File .\scripts\sync_skill.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\set_mcp_mode.ps1 -Mode ReadOnly
```

`set_mcp_mode.ps1` 如果不传 `-ZoteroExe`，会尝试从 PATH 查找 `zotero.exe`；否则请显式传入 `-ZoteroExe`。
