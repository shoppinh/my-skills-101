# my-skills-101

A collection of agent skills for engineering workflows, handoffs, Azure, and Microsoft Foundry. Skills follow the [Agent Skills](https://agentskills.io/) format.

**Install with the [Skills CLI](https://skills.sh/)** (`npx skills`), not by cloning this repo into `~/.agents/skills`.

## Quick install

```bash
# Interactive: pick a category (engineering-flow, productivity, azure-microsoft)
./scripts/install.sh

# Install a category (non-interactive)
SKILLS=engineering-flow ./scripts/install.sh
SKILLS=productivity ./scripts/install.sh
SKILLS=azure-microsoft ./scripts/install.sh

# Multiple categories
SKILLS=engineering-flow,productivity ./scripts/install.sh

# Install everything globally for Cursor
SKILLS=all ./scripts/install.sh
```

```bash
# Or use npx skills directly
npx skills add shoppinh/my-skills-101 --all -g -a cursor -y

# Preview available skills without installing
npx skills add shoppinh/my-skills-101 -l

# Update installed skills later
npx skills update -g
```

### Categories

| ID | Alias | Skills |
|---|---|---|
| `engineering-flow` | `engineering` | Grill → PRD → issues → TDD implement, triage, codebase health |
| `productivity` | — | work-summary, frontend-design, review-and-ship, find-skills, write-skill, … |
| `azure-microsoft` | `azure` | azure-observability, azure-postgres, microsoft-foundry |

List categories: `node scripts/lib/bundles.mjs list`

After installing **engineering-flow**, run **`/setup-matt-pocock-skills`** once per target repo.

## In Cursor

Ask the agent to **`/install-skills`** (or "install my skills") to run the installer skill, which uses `npx skills` with the right flags for your machine.

## Skill catalog

### Engineering flow

| Skill | Purpose |
|---|---|
| `ask-matt` | Router: which skill or flow fits your situation |
| `setup-matt-pocock-skills` | One-time repo setup (issue tracker, triage labels, domain docs) |
| `grilling` | Interview primitive for plans and designs |
| `grill-me` | Stateless grilling (no codebase) |
| `grill-with-docs` | Grilling that writes `CONTEXT.md` and ADRs |
| `handoff` | Compact a session into a markdown handoff file |
| `to-prd` | Turn the thread into a PRD on the issue tracker |
| `to-issues` | Split a PRD into grabbable issues |
| `implement` | Implement from a PRD/issue (drives `tdd`, then `code-review`) |
| `tdd` | Test-driven development |
| `code-review` | Standards + spec review of a diff |
| `triage` | Move incoming issues/PRs through triage roles |
| `diagnosing-bugs` | Diagnosis loop for hard bugs |
| `domain-modeling` | Domain language, glossary, ADRs |
| `codebase-design` | Deep-module design vocabulary |
| `improve-codebase-architecture` | Surface deepening opportunities (HTML report) |
| `design-an-interface` | Parallel interface design exploration |
| `prototype` | Throwaway prototype for a design question |
| `research` | Background research → cited Markdown file |

### Productivity & meta

| Skill | Purpose |
|---|---|
| `work-summary` | Session handoff as a skimmable HTML report |
| `spec-to-html` | Convert markdown design spec to beautiful interactive HTML |
| `frontend-design` | Production-grade frontend UI styling |
| `review-and-ship` | Self-review and open a PR/MR |
| `find-skills` | Discover skills from the open ecosystem |
| `write-skill` | Author new skills |
| `writing-great-skills` | Reference for writing skills well |
| `teach` | Multi-session learning in the workspace |
| `loop-me` | Grill specs for workflows in this workspace |

### Azure & Microsoft

| Skill | Purpose |
|---|---|
| `azure-observability` | Azure Monitor, App Insights, Log Analytics, KQL |
| `azure-postgres` | Azure PostgreSQL Flexible Server, Entra ID auth |
| `microsoft-foundry` | Foundry agents, deploy, eval, fine-tune |

## Team / reproducible installs

Install a curated set into a dotfiles or tooling repo, commit `skills-lock.json`, then restore on a new machine:

```bash
npx skills add shoppinh/my-skills-101 --skill work-summary --skill find-skills -a cursor -y
git add skills-lock.json .agents/
git commit -m "chore: add agent skills"

# On another machine (experimental)
npx skills experimental_install
```

## Development

This repository is the **source** for the skills. To work on a skill, edit it here and push to GitHub; consumers pick up changes via `npx skills update`.

Do not rely on cloning this repo directly into `~/.agents/skills` unless you are actively developing skills in this checkout.

## License

Private / team use unless otherwise noted per skill.
