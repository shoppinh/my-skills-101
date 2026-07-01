---
name: work-summary
description: Summarize the agent's latest work in the current session and export it as a standalone HTML report. Use when the user wants a work summary exported to HTML, or invokes /work-summary.
---

Summarize what was accomplished in this session and write a self-contained HTML file the user can open in a browser.

Do NOT interview the user. Synthesize from conversation history, git state, and any artifacts already produced.

## Gather sources

1. **Conversation** — goals, decisions, blockers resolved, open items.
2. **Git** — `git status`, `git diff`, recent commits on the current branch. Skip git commands if not in a repo.
3. **Artifacts** — PRs, issues, plans, ADRs, test results. Reference by path or URL; do not duplicate their full content.

## Summary structure

| Section | Content |
|---|---|
| Title | Task or feature name |
| Overview | 2–4 sentences: what was asked, what was delivered |
| Accomplishments | Bullet list of concrete outcomes |
| Files changed | Path + one-line description per file |
| Key decisions | Trade-offs or choices made and why |
| Verification | Tests run, commands executed, results |
| Open items | Unfinished work, follow-ups, known gaps |

Omit empty sections. Keep prose tight; this is a handoff artifact, not a blog post.

## Export

1. Write a single `.html` file with embedded CSS (no external assets).
2. Default path: `work-summary-<YYYY-MM-DD>-<slug>.html` at the repo root, or the workspace root if not in a repo. Use a short slug from the task title.
3. Tell the user the absolute path when done.

## HTML template

Use this structure. Replace placeholders; escape user content for HTML (`&`, `<`, `>`, `"`).

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{{TITLE}}</title>
  <style>
    :root { --bg: #0f1117; --surface: #1a1d27; --text: #e6e8ef; --muted: #8b90a0; --accent: #6c9eff; --border: #2a2e3d; }
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body { font-family: system-ui, -apple-system, sans-serif; background: var(--bg); color: var(--text); line-height: 1.6; padding: 2rem 1rem; }
    main { max-width: 52rem; margin: 0 auto; }
    h1 { font-size: 1.75rem; font-weight: 600; margin-bottom: 0.25rem; }
    .meta { color: var(--muted); font-size: 0.875rem; margin-bottom: 2rem; }
    section { background: var(--surface); border: 1px solid var(--border); border-radius: 8px; padding: 1.25rem 1.5rem; margin-bottom: 1rem; }
    h2 { font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.06em; color: var(--muted); margin-bottom: 0.75rem; }
    ul { padding-left: 1.25rem; }
    li { margin-bottom: 0.35rem; }
    code { font-family: ui-monospace, monospace; font-size: 0.85em; background: var(--bg); padding: 0.1em 0.35em; border-radius: 3px; }
    a { color: var(--accent); }
    .status-pass { color: #6ee7a0; }
    .status-fail { color: #f87171; }
  </style>
</head>
<body>
  <main>
    <h1>{{TITLE}}</h1>
    <p class="meta">{{DATE}} · {{BRANCH_OR_WORKSPACE}}</p>
    <!-- One <section> per non-empty summary section -->
  </main>
</body>
</html>
```

## Rules

- Do not include secrets, tokens, or credentials in the HTML.
- Prefer links and paths over pasting large code blocks. Short snippets (≤15 lines) are fine when they illustrate a key change.
- If nothing substantive was done, say so in the overview and still export a minimal HTML file.
