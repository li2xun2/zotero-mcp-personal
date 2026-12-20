---
id: personal-library-ai-workflow
description: 在 Zotero 我的文库（个人库）中做 AI 文献检索、候选筛选、导入、阅读笔记、证据表和写作引用
version: 1
contexts: any
activation: auto
---

# Personal library AI workflow

Use this skill when the user asks to work in **My Library / 我的文库** (usually `libraryID: 1`): survey a topic, import papers, organize them, take reading notes, build an evidence table, or verify citations.

Do not confuse this with a team/group-library workflow: group libraries may use a different libraryID and a different collection policy.

## Destination and safety

- Default destination: **My Library**. Verify with `library_search` using `libraryID: 1`.
- Existing collections may be named:
  - `个人阅读`
  - `个人论文`
  - `个人项目`
  - `待整理`
  Resolve the actual collection IDs at runtime; names are examples, not guaranteed IDs.
- New unclassified items go to `待整理`.
- Before writing, ask the user to select **我的文库** in Zotero. Import tools may use the currently selected library even when a libraryID is passed.
- Do not modify existing collections, tags, or items unless the user explicitly asks. Never delete or merge existing items.
- Do not modify plugin-owned metadata such as an `Addon Item` or reading-time notes.

## Search and screening

- Use `literature_search` for academic papers (OpenAlex, arXiv, Europe PMC). Run several query variants.
- Use `library_search` with `libraryID: 1` to deduplicate against My Library and the candidate set.
- Default to 15 candidates unless the user specifies otherwise.
- Present a compact table: title, authors, year, venue, DOI/arXiv ID, relevance, and proposed collection. Do not import until the user approves, unless explicitly told to import directly.

## Import and classification

- Use `library_import` with DOI or arXiv identifiers; do not pass a page URL when an identifier is available.
- Import in batches. Check duplicates already in My Library and within the batch. Report unresolved identifiers and failures.
- If no theme is approved, import into `待整理`. Otherwise use the approved collection.
- Suggested tags for new imports:

```text
AI调研
状态:待读
年份:<year>
来源:<OpenAlex|arXiv|Europe PMC>
相关性:高
相关性:中
```

- Propose classification into `个人阅读`, `个人论文`, `个人项目`, or `待整理`. Move only newly imported items.

## Reading and notes

- Use `paper_read` / `library_retrieve` to read selected entries and attachments.
- When asked for notes, use `note_write` on the relevant item. Include page/step references and separate direct claims from summaries.
- Suggested status tags: `状态:待读`, `状态:在读`, `状态:已读`, `状态:待整理`.
- Do not invent page numbers, quotations, or citations.

## Writing and citation verification

- Build evidence tables with claim, source item, page/step, quotation or paraphrase, support type, and confidence.
- Use `library_cite` for citation verification and formatted references. Cite only items actually in the library.
- When drafting, use only approved evidence; mark unsupported claims `[NEED SOURCE]`.
- Do not change `.bib` files or auto-export Better BibTeX over existing citation keys.

## Final report

Report in Chinese: candidates found, selected/imported items, duplicates skipped, unresolved identifiers, destination collection, tags applied, and any missing source pages. Summarize coverage limits instead of claiming an exhaustive survey.
