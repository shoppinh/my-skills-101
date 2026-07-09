---
name: spec-to-html
description: Convert a markdown design spec (PRD, RFC, system architecture, API/database spec) into a beautiful, interactive, and reader-centric HTML living-spec. Use when user wants to export a design spec to HTML, format a PRD/RFC for stakeholders, or create a presentation-ready spec page.
---

# Spec to HTML

A **living-spec**: one self-contained `.html` file that presents a technical design spec (PRD, RFC, architecture, API, database) in a highly readable, interactive, and beautifully styled format.

Do **not** invent content. Synthesize and preserve all details from the input markdown spec, using styling guidelines from `frontend-design` to elevate its presentation.

**Output:** `[spec-name]-spec.html` at the same directory as the input spec (or repo root if input is piped).

## Scope

| Input Source | Action |
|---|---|
| **Markdown File** | Read file, parse frontmatter + content, convert to styled HTML |
| **Piped Content** | Convert the provided markdown string directly into styled HTML |

## Workflow

### 1. Parse Markdown Spec
Identify key sections: title, metadata, abstract, goals, system architecture, detailed design (APIs, schemas), decisions, and open items.

### 2. Choose Aesthetic Direction
Read `frontend-design` first. Select an intentional aesthetic direction (e.g., *editorial journal*, *technical blueprint*, *sleek dark terminal*, *modern dashboard*) and note it in an HTML comment.

### 3. Translate to Living-Spec Components
Structure the document using semantic HTML, mapping markdown features to specialized **living-spec** layout blocks. Use [REFERENCE.md](REFERENCE.md) for HTML templates, styling systems, and interactive JS controls.

### 4. Build Interactive Enhancements
Include theme toggles, a sticky table of contents (scroll-spy), goals checklists, collapsible JSON/schema blocks, code-copy utility, and Mermaid diagram support.

### 5. Verify & Deliver
1. Verify readability across screen widths, contrast accessibility, and print view.
2. Save the self-contained HTML file.
3. Report the absolute path and summarize the aesthetic and key interactive features in chat.

## Rules
- **No loss of detail:** Never summarize away technical details, API fields, or code blocks.
- **Self-contained:** Single HTML file with embedded CSS and minimal vanilla JS. Fonts via CDN only.
- **Human-centric UX:** Use clear typography hierarchy, responsive layout, and distinct visual callouts.

## Related skills

| Skill | Use instead when |
|---|---|
| `work-summary` | Generating a session/commit handoff report rather than a design spec |
| `frontend-design` | Directing overall styling rules and aesthetic directions |
