---
name: work-summary
description: Summarize the agent's latest work in the current session and export it as a human-friendly, beautifully designed standalone HTML report. Use when the user wants a work summary exported to HTML, or invokes /work-summary.
---

Summarize what was accomplished in this session and write a self-contained HTML file anyone can open in a browser and understand in under two minutes.

Do NOT interview the user. Synthesize from conversation history, git state, and any artifacts already produced.

**Primary audience:** the user and teammates who may not have followed the session. Write for humans first, engineers second.

## Gather sources

1. **Conversation** — goals, decisions, blockers resolved, open items.
2. **Git** — `git status`, `git diff`, recent commits on the current branch. Skip git commands if not in a repo.
3. **Artifacts** — PRs, issues, plans, ADRs, test results. Reference by path or URL; do not duplicate their full content.

## Human-friendly content

Translate technical work into plain language. Every section should answer a question a busy reader would ask.

| Reader question | Section | How to write it |
|---|---|---|
| What happened? | At a glance | 1–2 sentences in everyday language. No jargon unless defined inline. |
| Did we finish? | Status | Clear badge: **Complete**, **In progress**, or **Blocked**. One line on why. |
| What got done? | Accomplishments | Outcome-focused bullets ("Users can now …") not task-focused ("Updated `Foo.cs`"). |
| Why does it matter? | Overview | 2–4 sentences: original ask → what was delivered → user-visible impact. |
| What changed? | Files changed | Plain description first; file path second. Group by area if >5 files. |
| Why this approach? | Key decisions | Short "We chose X because Y" prose. Avoid acronym dumps. |
| Does it work? | Verification | Human summary first ("All 42 tests passed"), technical detail in a collapsible block. |
| What's left? | Next steps | Actionable items with owner hints when known ("Needs review before merge"). |

### Writing rules

- Use **active voice** and **complete sentences**. Not telegraphic dev notes.
- Define or avoid jargon. Say "automated tests" before "CI"; say "the login page" before component names.
- Lead with **outcomes**, then **evidence** (paths, commands, commit SHAs).
- Use **human dates** in the header (e.g. "Wednesday, 2 July 2026") plus ISO in a `<time datetime="…">` element.
- Omit empty sections. Tight prose is fine; cryptic prose is not.

## Summary structure

| Section | Content |
|---|---|
| Title | Plain-language task or feature name (not branch name or ticket ID alone) |
| At a glance | Status badge + one-sentence takeaway |
| Overview | What was asked, what was delivered, why it matters |
| Accomplishments | Concrete outcomes in plain language |
| Files changed | What changed and where (grouped, described human-first) |
| Key decisions | Trade-offs in accessible prose |
| Verification | Results anyone can interpret; technical detail optional/collapsible |
| Next steps | Open items, follow-ups, known gaps |

## Design (required)

**Always read and apply `frontend-design` before writing the HTML file.**

The work-summary skill owns **content, clarity, and information architecture**; `frontend-design` owns **aesthetic direction and visual execution**. Do not use generic system templates.

When applying `frontend-design` to the report:

1. **Context** — A handoff document for humans: managers, PMs, and engineers skimming on phone or in a meeting. Scannability and warmth matter as much as polish.
2. **Tone** — Pick one bold aesthetic direction per report. Vary across sessions. The *writing* stays friendly; the *visuals* can be bold.
3. **Typography** — Distinctive display + body font pairings (`@font-face` or Google Fonts `<link>`, the only allowed external asset). Comfortable body size (≥1rem), generous line-height (≥1.6), readable measure (~65ch).
4. **Layout** — Above-the-fold **at-a-glance** block: status, date, one-line summary. Table of contents with jump links when ≥4 sections. Clear visual hierarchy (H1 → lead → sections).
5. **Motion** — At least one purposeful moment (staggered reveal, status pulse). Respect `prefers-reduced-motion`.
6. **Atmosphere** — Depth and texture per aesthetic. Never sacrifice text contrast (WCAG AA minimum).
7. **Data visualization** — Status badges, stat tiles, progress bars, timelines, checklists with ✓/✗ chips. Make numbers and pass/fail instantly readable.
8. **Human UX details** — Include all that apply:
   - Skip-to-content link
   - Sticky or inline section nav on long reports
   - `<details>`/`<summary>` for technical depth (file lists, raw commands, diffs)
   - Clickable `file://`-safe paths and `https://` links styled distinctly
   - Print stylesheet (`@media print`): hide nav/animations, black-on-white, page breaks between major sections
   - Responsive: single column on narrow viewports, no horizontal scroll for body text
9. **Semantic HTML** — `<main>`, `<nav>`, `<section>`, `<article>`, headings in order, `aria-label` on nav. Screen-reader friendly first.

Self-contained output: one `.html` file, embedded CSS, optional minimal inline JS. External assets limited to font CDNs only.

## Export

1. Read `frontend-design`, commit to an aesthetic direction, then write the HTML.
2. Default path: `work-summary-<YYYY-MM-DD>-<slug>.html` at the repo root, or workspace root if not in a repo. Slug from the plain-language title (lowercase, hyphenated).
3. Open the file locally to sanity-check: readable without zooming, links work, status is obvious in 5 seconds.
4. Tell the user the absolute path and the one-line at-a-glance summary.

## Content mapping

Minimum blocks in the designed layout:

| Block | Required elements |
|---|---|
| **Header** | Title, human date, workspace/repo name, optional branch |
| **At a glance** | Status badge, 1-sentence takeaway, optional stat row (files touched, tests run) |
| **Nav** | Jump links to sections (if report has ≥4 sections) |
| **Overview** | Lead paragraph, plain language |
| **Accomplishments** | Checklist or cards with outcome-first copy |
| **Files changed** | Grouped list; full paths inside `<details>` if >8 files |
| **Key decisions** | Callout cards with "We chose … because …" |
| **Verification** | Pass/fail summary visible; commands/logs in `<details>` |
| **Next steps** | Numbered list, only if non-empty |
| **Footer** | "Generated from session work summary" + timestamp |

Escape user content for HTML (`&`, `<`, `>`, `"`).

## Rules

- Do not include secrets, tokens, or credentials in the HTML.
- Prefer links and paths over large code blocks. Short snippets (≤15 lines) inside collapsible sections when they illustrate a key change.
- If nothing substantive was done, say so plainly in at-a-glance and overview; still export a well-designed minimal file.
- Never skip `frontend-design`. Never ship a wall of monospace paths without plain-language context.
- A correct report is one a non-engineer can skim and still understand what was accomplished.
