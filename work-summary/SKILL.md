---
name: work-summary
description: Handoff the current session as a standalone HTML report teammates can skim in under two minutes; commit-range when from <commit> is given. Use for /work-summary, session handoff, status export. Not calendar commit digests (what-did-i-get-done).
---

# Work Summary

A **handoff**: one self-contained `.html` file teammates can open and **skim** in under two minutes.

Do **not** interview the user. Synthesize from conversation history, git state, and artifacts already produced.

**Output:** `work-summary-<YYYY-MM-DD>-<slug>.html` at repo root (or workspace root if not in a repo). **Slug:** lowercase hyphenated title; commit-range append short base SHA (e.g. `work-summary-2026-07-04-from-a1b2c3d-login-fix.html`).

## Scope

| Mode | Trigger | Primary source |
|---|---|---|
| **Session** (default) | `/work-summary` or any request **without** a commit ref | **This conversation** + session git (`status`, `diff`, commits made during the chat) |
| **Commit-range** | `/work-summary from <commit>`, `--from <commit>`, "since commit …" | Git `<commit>..HEAD` + working tree; conversation for context only |

**Session** is the default. Never widen to full branch history or arbitrary `git log` unless the user supplied a base commit.

## Workflow

### 1. Gather sources

**Session mode**

| Source | What to extract |
|---|---|
| Conversation | **Primary.** Goals, decisions, blockers, outcomes, and open items from **this session only** |
| Git | Supporting evidence: `git status`, `git diff`, commits touched in this session. Skip if not in a repo. Do **not** substitute a broad `git log` for missing conversation context |
| Artifacts | PRs, issues, plans, ADRs, test results referenced **in this session**. Link by path or URL; do not paste full content |

**Commit-range mode** — validate `<commit>` first (`git rev-parse --verify <commit>^{commit}`). If not an ancestor of `HEAD`, stop and report the error. Then gather per [REFERENCE.md#commit-range-scope](REFERENCE.md#commit-range-scope). Read conversation for decisions, verification, and intent; do not let chat history override what git shows.

Link external work when tools are available (PR URL, work item ID). Never include secrets.

**Done when:** every stated session goal (or commit-range change set) is mapped to an accomplishment, blocked item, or explicitly deferred; git and artifacts cited only as evidence.

### 2. Determine status

| Status | When |
|---|---|
| **Complete** | Stated goal met; verification green or user accepted outcome |
| **In progress** | Meaningful work landed but goal or follow-up remains |
| **Blocked** | Cannot proceed without external input, failing checks, or missing access |

**At-a-glance** must convey status within 5 seconds of opening the report.

### 3. Write content

Draft per [REFERENCE.md#reader-questions--sections](REFERENCE.md#reader-questions--sections). When writing section copy, see [EXAMPLES.md](EXAMPLES.md).

Required sections when non-empty: **At a glance**, **Overview**, **Accomplishments**, **Files changed**, **Key decisions**, **Verification**, **Next steps**. Omit empty sections.

Layout blocks: [REFERENCE.md#content-mapping-layout-blocks](REFERENCE.md#content-mapping-layout-blocks).

### 4. Design and export

Read [`frontend-design`](../frontend-design/SKILL.md) before writing HTML. This skill owns content and information architecture; `frontend-design` owns aesthetic execution.

Self-contained: one `.html` file, embedded CSS, optional minimal inline JS. External assets: font CDNs only. Escape user content (`&`, `<`, `>`, `"`).

Report-specific UX constraints: [REFERENCE.md#handoff-ux](REFERENCE.md#handoff-ux).

**Done when:** `frontend-design` read; one aesthetic direction noted in an HTML comment; every item in [REFERENCE.md#pre-export-checklist](REFERENCE.md#pre-export-checklist) satisfied.

### 5. Deliver

1. Open the file locally: **at-a-glance** readable without scrolling on desktop, links work, status obvious.
2. Report absolute path to the user.
3. Repeat the one-sentence **at-a-glance** takeaway in chat.

If nothing substantive was done, say so plainly in at-a-glance and overview; still ship a well-designed minimal handoff file.

## Rules

- **No commit argument → session scope** (see Scope table).
- No secrets, tokens, or credentials in the HTML.
- Prefer links and paths over large code blocks. Snippets ≤15 lines inside `<details>` when they illustrate a key change.
- Never ship a wall of monospace paths without plain-language context.
- A correct handoff is one a non-engineer can **skim** and still understand what was accomplished.

## Related skills

| Skill | Use instead when |
|---|---|
| `what-did-i-get-done` | **Plain-text** status from **authored commits over calendar dates** (yesterday, last week), no HTML report |
| `frontend-design` | Any visual/styling decisions for the HTML report |
