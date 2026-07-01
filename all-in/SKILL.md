---
name: all-in
description: "Review latest local git changes (diff vs default base branch), and when quality checks pass, open a pull request / merge request on the host inferred from `origin` (GitHub, GitLab, Azure DevOps) using MCP-first create flows with CLI fallbacks. USE FOR: (1) go all in / ship current branch after self-review, (2) review uncommitted + committed work since merge-base then open PR, (3) compact PR title plus detailed body (summary, changes, test plan), invokes /all-in. NOT FOR: reviewing an existing remote PR only — use super-review-coder; fixing review threads — use super-comment-resolver."
license: Apache-2.0
metadata:
  category: workflow
disable-model-invocation: true
---

# Super review n ship

**Review** the **latest code changes** in the working repo (committed and optionally staged/uncommitted), decide if they are **ship-ready**, and if so **create** a **PR/MR** on the forge that matches **`git remote get-url origin`**. Use **host MCPs** when connected; otherwise **CLI** (`gh`, `glab`, `az repos`). Always propose a **compact title** and a **detailed description** before any create call.

## Operational triggers (see `description` in frontmatter)

- Local branch ready to ship, want review-then-PR in one flow — same intents as the frontmatter `description`.

## MCP stack (preferred → fallback)

| Priority | Role | Typical MCP / mechanism |
| -------- | ---- | ------------------------- |
| 1 | Plan / gate | `sequential-thinking` or equivalent: scope → risks → ship/no-ship |
| 2 | Create PR/MR | GitHub / GitLab / Azure DevOps MCP matching **detected forge** from `origin` |
| 3 | Git | Status, diff, log, push; generic Git MCP or shell |
| 4 | CLI | `gh pr create`, `glab mr create`, `az repos pr create` |
| 5 | Block | If no MCP and no CLI for that host, output **exact commands** and title/body for manual create |

**Never** claim a PR was opened without a successful API/MCP/CLI response. **Never** create a PR without the [user confirmation before opening PR](#user-confirmation-before-opening-pr-required) step.

## Detect forge from `origin`

Run `git remote get-url origin` (or user-specified `--remote`). Normalize **SSH** and **HTTPS** forms.

| Remote pattern (case-insensitive) | Platform | Create intent |
| --------------------------------- | -------- | --------------- |
| `github.com`, `ssh.github.com`, enterprise `github.*` | GitHub | Open PR: head branch → base (default branch) |
| `gitlab.com`, `gitlab.*`, self-hosted GitLab host | GitLab | Open MR |
| `dev.azure.com`, `visualstudio.com`, `ssh.dev.azure.com` (`v3/...`) | Azure DevOps | Open PR in project/repo |

**Override:** `--provider github|gitlab|azuredevops|auto` when `origin` is ambiguous (multiple remotes, mirror URL).

Parse **owner/repo** (GitHub), **namespace/project** or path (GitLab), **org/project/repo** (ADO) from the URL for MCP arguments.

## What to review (“latest changes”)

Default scope:

1. **Base branch:** `main`, else `master`, else `develop` — use first that exists on `origin` (`git ls-remote --heads origin`). Allow `--base <branch>` override.  
2. **Range:** `git merge-base origin/<base> HEAD` … `HEAD` — include **commits** on current branch not in base.  
3. Optionally include **working tree** vs `HEAD`: `git diff` / `git diff --cached` when user asks to include uncommitted work (default: **warn** if dirty tree; ask whether to include or commit first).

Review checklist (adapt to stack: Node, Python, Go, etc.):

- **Correctness / regressions** from diff and commit messages  
- **Security:** secrets, injection, auth gaps (high signal only)  
- **Tests / lint:** run project-standard commands if discoverable (`package.json`, `Makefile`, CI config); if unknown, say what was **not** run  
- **Hygiene:** debug prints, TODO landmines, obvious dead code  

**Ship-ready bar:** no **High**-severity unresolved issues from this pass. **Medium** issues: summarize and ask user **ship anyway?** before PR confirmation. If user declines, **do not** open PR.

## PR title and body (required quality)

**Title (compact):**

- ≤ **72** characters when possible (GitHub UI comfort)  
- Imperative mood: `Add …`, `Fix …`, `Refactor …`  
- Optional scope: `feat(api): shorten validation path`  
- Derive from commit subjects + primary change; avoid vague `Update code`

**Description (detailed), use this structure in markdown:**

```markdown
## Summary
<2–4 sentences: user-visible outcome, motivation>

## Changes
- <bullet per logical change; link files or areas>
- ...

## Test plan
- [ ] <what you ran or manual steps>
- [ ] <or “Not run — reason”>

## Notes / risks
<rollout, migrations, feature flags — or “None”>
```

If commits reference **Jira keys**, add `Related: ABC-123` (optional Atlassian MCP to expand one line — if unavailable, keys only).

## User confirmation before opening PR (required)

Do **not** call create-PR/MR APIs until:

1. **Preview** — Show proposed **title** (full), **base ← head** branches, and **complete** markdown **description**.  
2. **Stop and ask** — e.g. “**Open PR** on \<host\> with this title/body? Reply **yes** to create, **no** to cancel.”  
3. **Strict yes** — same rule as super-review-coder: only explicit **yes** / **create it** / **approved, open PR**; on **no** or ambiguity, **do not** create.  
4. **Precondition** — Branch must exist on remote (`git push -u origin HEAD` if needed) after user confirms **push** if not already published (separate mini-confirm for push if policy-sensitive).

If review fails ship-ready and user still wants a draft PR, require explicit **yes, open draft despite findings** before creating (use draft flag when host supports it).

## Workflow

### Phase 1: Context

- Current branch, `origin` URL → forge + repo coordinates  
- Merge-base with `--base` (auto-detect default branch)  
- `git log` / `git diff` for review scope  

### Phase 2: Review

- Execute checklist; collect **blocking** vs **non-blocking** items  
- If blocking: report and **stop** (no PR) unless user overrides with explicit documented consent  

### Phase 3: Compose title + description

- Fill template; ensure **Summary** matches actual diff  

### Phase 4: Confirmation + push + create

- Run [User confirmation before opening PR](#user-confirmation-before-opening-pr-required)  
- Push branch if needed (with confirmation)  
- Create via **forge MCP**; fallback **CLI** for that host  

### Phase 5: Handoff

Return **PR/MR URL**, copy of final title, and note if draft.

## Runtime arguments (optional)

- `--base <branch>`: target base (default: detect `main` / `master` / `develop`)  
- `--remote <name>`: default `origin`  
- `--provider <auto|github|gitlab|azuredevops>`  
- `--include-dirty`: include unstaged/staged diff in review narrative (still recommend clean commit before ship)  
- `--draft`: prefer draft PR/MR when API supports  

## Troubleshooting

| Issue | Resolution |
| ----- | ---------- |
| No `origin` | Ask user to add remote or pass URL + provider |
| Default branch unknown | `git symbolic-ref refs/remotes/origin/HEAD` or ask |
| MCP create unsupported | Use `gh` / `glab` / `az repos pr` with same title/body |
| ADO SSH `v3/org/project/repo` | Map org, project, repo for `az repos pr create` |
| User says ship with failing tests | Require explicit typed confirmation; prefer draft |

## Principles

- **Review evidence** before ship; no rubber-stamping.  
- **One confirmation** for PR content; separate confirm for push if not already on remote.  
- **Title tight, body complete** — reviewers should not need to guess intent.  

