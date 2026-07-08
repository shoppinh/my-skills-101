---
name: install-skills
description: Install or update skills from kienmac2k/my-skills-101 using the Skills CLI (npx skills). Use when setting up a new machine, onboarding to this collection, or when the user says install skills, install my skills, or /install-skills.
disable-model-invocation: true
---

# Install Skills

Install skills from **`kienmac2k/my-skills-101`** with the [Skills CLI](https://skills.sh/). Do not clone this repo into agent directories; use `npx skills add`.

## Source

```
kienmac2k/my-skills-101
```

Equivalent: `https://github.com/kienmac2k/my-skills-101`

## Workflow

### 1. Choose scope and agent

| Decision | Default | Flag |
|---|---|---|
| Scope | **Global** (available in all projects) | `-g` |
| Agent | **Cursor** when running in Cursor | `-a cursor` |
| Non-interactive | Yes | `-y` |

Use **project** scope (omit `-g`) only when the user wants skills committed with a specific repo.

If the user is in Claude Code, Codex, or another agent, set `-a` accordingly (`-a '*'` for all detected agents).

### 2. Choose what to install

| Option | Command |
|---|---|
| **Everything** | `npx skills add kienmac2k/my-skills-101 --all -g -a cursor -y` |
| **Engineering bundle** | See [Engineering bundle](#engineering-bundle) below |
| **Specific skills** | `npx skills add kienmac2k/my-skills-101 --skill <name> ... -g -a cursor -y` |
| **Preview only** | `npx skills add kienmac2k/my-skills-101 -l` |

Ask only if the user did not say which set they want. Default to **everything** when they say "install my skills" or `/install-skills`.

### 3. Run the install

Execute the command. Wait for success before reporting done.

Optional wrapper (same defaults as global Cursor install):

```bash
./scripts/install.sh
```

Override defaults:

```bash
SCOPE=project AGENT=cursor SKILLS=all ./scripts/install.sh
SKILLS=work-summary,find-skills ./scripts/install.sh
```

### 4. Post-install

1. Run `npx skills ls -g` (or `npx skills list` for project scope) and confirm the new skills appear.
2. Tell the user what was installed and where (global: `~/.cursor/skills/` / `~/.agents/skills/` depending on agent; project: `./.agents/skills/`).
3. If they installed the **engineering bundle**, remind them to run **`/setup-matt-pocock-skills`** once per target repo before the other engineering skills.
4. For updates later: `npx skills update -g` (or `npx skills update` for project scope).

## Engineering bundle

```bash
npx skills add kienmac2k/my-skills-101 -g -a cursor -y \
  --skill ask-matt \
  --skill setup-matt-pocock-skills \
  --skill grilling --skill grill-me --skill grill-with-docs \
  --skill handoff --skill to-prd --skill to-issues --skill implement \
  --skill tdd --skill code-review --skill triage \
  --skill diagnosing-bugs --skill domain-modeling --skill codebase-design \
  --skill improve-codebase-architecture --skill design-an-interface \
  --skill prototype --skill research
```

## Update existing installs

```bash
npx skills update -g
# or one skill:
npx skills update work-summary -g
```

## Rules

- Always use `npx skills`; do not manually copy skill folders from a git clone unless the user is developing skills in this repo.
- Prefer `-y` so installs are non-interactive.
- Do not install secrets or tokens; skills are instructions only.
- If `npx skills` fails (network, rate limit), suggest `export GITHUB_TOKEN=...` and retry.
