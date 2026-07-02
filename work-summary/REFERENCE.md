# Work Summary — Reference

Content guidance, layout blocks, and handoff UX constraints. Load when drafting or polishing a report.

## Reader questions → sections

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

## Writing rules

- Use **active voice** and **complete sentences**. Not telegraphic dev notes.
- Define or avoid jargon. Say "automated tests" before "CI"; say "the login page" before component names.
- Lead with **outcomes**, then **evidence** (paths, commands, commit SHAs).
- Use **human dates** in the header plus ISO in `<time datetime="…">`.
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

## Content mapping (layout blocks)

Minimum blocks in the designed layout:

| Block | Required elements |
|---|---|
| **Header** | Title, human date, workspace/repo name, optional branch; commit-range adds base→tip SHAs |
| **At a glance** | Status badge, 1-sentence takeaway, optional stat row (files touched, tests run) |
| **Nav** | Jump links to sections (if report has ≥4 sections) |
| **Overview** | Lead paragraph, plain language |
| **Accomplishments** | Checklist or cards with outcome-first copy |
| **Files changed** | Grouped list; full paths inside `<details>` if >8 files |
| **Key decisions** | Callout cards with "We chose … because …" |
| **Verification** | Pass/fail summary visible; commands/logs in `<details>` |
| **Next steps** | Numbered list, only if non-empty |
| **Footer** | "Generated from session work summary" + timestamp |

## Handoff UX

Apply [`frontend-design`](../frontend-design/SKILL.md). This skill adds report-specific constraints on top:

1. **Audience** — Managers, PMs, and engineers **skimming** on phone or in a meeting. Warmth and scannability matter.
2. **Above the fold** — **At-a-glance**: status badge, human date, one-line takeaway. Optional stat row (files touched, tests run).
3. **Layout blocks** — See [Content mapping](#content-mapping-layout-blocks) above.
4. **Data visualization** — Status badges, stat tiles, progress bars, checklists with ✓/✗ chips. Pass/fail instantly readable.
5. **Human UX details** — Include all that apply:
   - Skip-to-content link
   - Sticky or inline section nav when ≥4 sections
   - `<details>`/`<summary>` for technical depth (file lists, raw commands, diffs)
   - Clickable `file://`-safe paths and `https://` links styled distinctly
   - Print stylesheet (`@media print`): hide nav/animations, black-on-white, page breaks between major sections
   - Responsive: single column on narrow viewports, no horizontal scroll for body text
6. **Semantic HTML** — `<main>`, `<nav>`, `<section>`, headings in order, `aria-label` on nav.

## Commit-range scope

Git-anchored handoff when the user supplies a base commit. Triggers: see Scope table in `SKILL.md`.

`<commit>` accepts full or short SHA, tag, or ref resolvable in the current repo.

### Git commands

Run in repo root (or note which sub-repo when in a monorepo):

```bash
# Validate base
git rev-parse --verify <commit>^{commit}

# Commits in range (exclude merge commits unless they carry the only change)
git log <commit>..HEAD --no-merges --format='%h %s (%an, %ci)'

# Committed file changes
git diff <commit>..HEAD --stat
git diff <commit>..HEAD --name-only

# Uncommitted (always include in "to now")
git status --short
git diff --stat
git diff --cached --stat
```

**Range semantics:** `<commit>..HEAD` is exclusive of `<commit>`, inclusive of `HEAD`. "Now" means `HEAD` plus staged and unstaged working-tree changes. Say so explicitly in the header when uncommitted files exist.

### Header metadata (commit-range)

Include in the header or an "Scope" callout:

- Base: short SHA, subject, author date
- Tip: `HEAD` short SHA (and " + uncommitted changes" if applicable)
- Branch name when on a branch

Optional stat row: commit count, files changed, lines +/- (from `--stat`).

### Synthesis rules

- **Accomplishments** and **Files changed** come from git first; group by feature area, not by commit order.
- **Overview** may infer intent from commit messages + conversation; state assumptions plainly.
- **Key decisions** usually need conversation context; omit if unknown rather than inventing.
- Exclude merge commits from the narrative unless they are the substantive change.
- If `<commit>` is not an ancestor of `HEAD`, stop and report the error; do not silently switch scope.

### Monorepo

If `<commit>` exists only in a subdirectory repo, run git commands there and label the repo path in the header. Do not assume root unless the user specified root.

## Pre-export checklist

- [ ] Status badge matches session or range reality
- [ ] Commit-range header shows base SHA, tip, and uncommitted flag when applicable
- [ ] At-a-glance understandable without scrolling on desktop
- [ ] No secrets or tokens in body or collapsible sections
- [ ] All user-derived strings HTML-escaped
- [ ] Empty sections removed
- [ ] `prefers-reduced-motion` honored
- [ ] Print view readable
