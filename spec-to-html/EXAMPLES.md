# Spec to HTML — Examples

This guide shows how a markdown spec structure translates to living-spec HTML tags and CSS structures.

## 1. Input Markdown Design Spec (Example)

```markdown
# Feat: Cart Recovery Notifications
- **Author:** Jane Doe
- **Status:** Approved
- **Date:** 2026-07-04
- **Version:** v1.1

## Abstract
Send cart abandonment recovery emails to users within 60 minutes of cart inactivity.

## Goals & Non-Goals
- [x] Automatically identify inactive carts.
- [x] Send localized recovery emails.
- [ ] Process physical store inventory (Non-goal).

## System Design
```mermaid
graph TD
  Cart[User Cart] --> Monitor[Activity Monitor]
  Monitor -->|Inactive 1h| Email[Email Scheduler]
```

## API Specification
`POST /api/v1/recovery/send`

Request Payload:
```json
{
  "cart_id": "cart_90210",
  "recipient_email": "user@example.com"
}
```
```

---

## 2. Output HTML Living-Spec Structure

Here is how the compiler structures the output. Notice the semantic structure, the inclusion of Google Fonts, custom CSS variable styling, and responsive layout.

```html
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Spec: Cart Recovery Notifications</title>
  
  <!-- Font CDN -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Plus+Jakarta+Sans:wght@500;600;700;800&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet">
  
  <style>
    /* Embed the styling from REFERENCE.md here */
  </style>
</head>
<body>

  <!-- Sidebar Table of Contents -->
  <nav class="toc-sidebar" aria-label="Table of Contents">
    <div class="sidebar-header">
      <span class="logo">Living Spec</span>
      <button id="theme-toggle" aria-label="Toggle theme">☀️</button>
    </div>
    <ul class="toc-links">
      <li><a href="#metadata" class="toc-link active">Metadata</a></li>
      <li><a href="#abstract" class="toc-link">Abstract</a></li>
      <li><a href="#goals" class="toc-link">Goals & Non-Goals</a></li>
      <li><a href="#architecture" class="toc-link">System Design</a></li>
      <li><a href="#api-spec" class="toc-link">API Specification</a></li>
    </ul>
  </nav>

  <!-- Main Content Container -->
  <main class="main-content">
    
    <header class="spec-header" id="metadata">
      <div class="header-pre">Technical Design Spec</div>
      <h1 class="spec-title">Feat: Cart Recovery Notifications</h1>
      
      <div class="meta-grid">
        <div class="meta-card">
          <span class="meta-label">Author</span>
          <span class="meta-value">Jane Doe</span>
        </div>
        <div class="meta-card">
          <span class="meta-label">Status</span>
          <span class="status-badge badge-approved">Approved</span>
        </div>
        <div class="meta-card">
          <span class="meta-label">Date</span>
          <span class="meta-value">2026-07-04</span>
        </div>
        <div class="meta-card">
          <span class="meta-label">Version</span>
          <span class="meta-value">v1.1</span>
        </div>
      </div>
    </header>

    <section id="abstract">
      <h2>Abstract</h2>
      <p>Send cart abandonment recovery emails to users within 60 minutes of cart inactivity.</p>
    </section>

    <section id="goals">
      <h2>Goals & Non-Goals</h2>
      <ul class="goals-list">
        <li class="goal-item">Automatically identify inactive carts.</li>
        <li class="goal-item">Send localized recovery emails.</li>
        <li class="non-goal-item">Process physical store inventory.</li>
      </ul>
    </section>

    <section id="architecture">
      <h2>System Design</h2>
      <div class="diagram-wrapper">
        <pre class="mermaid">
graph TD
  Cart[User Cart] --> Monitor[Activity Monitor]
  Monitor -->|Inactive 1h| Email[Email Scheduler]
        </pre>
      </div>
    </section>

    <section id="api-spec">
      <h2>API Specification</h2>
      <p><code>POST /api/v1/recovery/send</code></p>
      
      <div class="code-container">
        <div class="code-header">
          <span class="code-lang">json</span>
          <button class="copy-btn">Copy</button>
        </div>
        <pre><code class="language-json">{
  "cart_id": "cart_90210",
  "recipient_email": "user@example.com"
}</code></pre>
      </div>
    </section>

  </main>

  <!-- Embed interactive JS from REFERENCE.md here -->
  <script src="https://cdn.jsdelivr.net/npm/mermaid/dist/mermaid.min.js"></script>
  <script>
    /* Theme toggle, code copy, scroll spy, and mermaid initializers */
  </script>
</body>
</html>
```
