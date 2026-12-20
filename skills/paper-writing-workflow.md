---
id: paper-writing-workflow
description: 以 Zotero 为证据库完成证据表、提纲、分节写作、引用核对和审稿式修改
version: 1
contexts: any
activation: auto
---

# Paper writing workflow

Use this skill when the user is drafting, revising, or reviewing a research paper and wants citations grounded in Zotero.

## Ground rules

- Work only with items that exist in the current Zotero library. Confirm the library and collection with the user if the destination is unclear.
- Never fabricate an item, citation key, DOI, page number, quotation, or experimental result.
- If a claim has no source, write `[NEED SOURCE]` and explain what kind of source is needed.
- Do not modify `references.bib`, `sources.bib`, or the manuscript's citation keys unless the user explicitly asks.
- Keep candidate selection and evidence review human-in-the-loop. Do not assume a search result is relevant.

## Step 1: Build an evidence table

Use `library_search`, `library_retrieve`, and `paper_read` to collect evidence. Prefer an evidence table over free-form summary:

| Claim | Zotero item | Page/step | Quote or paraphrase | Supports | Confidence |
|---|---|---|---|---|---|

Keep direct quotations separate from paraphrases. Mark missing evidence.

## Step 2: Outline

Produce a short outline for the requested venue. Each bullet should carry:

- the claim;
- the supporting Zotero item or citation key;
- a note when the claim is still unsupported.

## Step 3: Draft section by section

Write one section or a small set of paragraphs at a time. Use only approved evidence. Mark unsupported sentences `[NEED SOURCE]`. Do not add new papers during drafting without asking.

## Step 4: Verify citations

Before returning a final draft, use `library_cite` (or the corresponding citation tool) to verify the references used. Check:

- the item exists;
- title, authors, year, and DOI match;
- the quoted page or step is plausible;
- no duplicate or missing citation key.

## Step 5: Reviewer-style revision

When asked to review, report:

- unsupported claims;
- overstatements;
- missing citations;
- missing baselines or comparisons;
- methodological gaps;
- likely reviewer questions.

Prioritize by severity and propose concrete edits. Do not invent new results to close a gap.

## Final report

Report in Chinese: evidence selected, claims still unsupported, citations verified, files not changed, and remaining risks.
