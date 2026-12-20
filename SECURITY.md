# Security

## Do not commit

- Zotero MCP bearer tokens
- API keys (including model provider keys)
- `prefs.js`, `extensions.json`, or `zotero.sqlite`
- Plugin XPI files
- Personal PDFs, notes, paper drafts, or evaluation data
- Logs, backups, or screenshots containing secrets

## Token handling

- Keep the Zotero MCP token in the Zotero plugin profile and, for clients that support it, an environment variable such as `ZOTERO_MCP_TOKEN`.
- Use `<ZOTERO_MCP_TOKEN>` or `${ZOTERO_MCP_TOKEN}` in examples.
- Do not expose the local MCP endpoint to the public internet.

## Reporting

If you find a security issue, open a private report to the repository owner rather than posting real credentials or private data in a public issue.
