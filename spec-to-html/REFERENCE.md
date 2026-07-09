# Spec to HTML — Reference

Detailed layout blocks, CSS design system, interactive JavaScript snippets, and accessibility/print requirements for compiling markdown specs into living-specs.

## Layout & Semantic HTML

| Markdown Concept | HTML Tag / Class | Purpose & UX behavior |
|---|---|---|
| Spec Metadata | `<header class="spec-header">` | Contains title, subtitle, status badges, and metadata grid (Author, Date, Version). |
| Document Sections | `<section id="sec-id">` | Semantic container. Uses ID mapping for TOC navigation. |
| Table of Contents | `<nav class="toc-sidebar" aria-label="Table of Contents">` | Sticky navigation panel with active link tracking (scroll-spy). |
| Goals / Checklist | `ul.goals-list`, `li.goal-item`, `li.non-goal-item` | Custom bullet styling (✓ for goals, ✗ for non-goals). |
| Admonitions / Alert | `<div class="callout callout-type">` | Visual highlights for Note, Tip, Warning, Danger. |
| Code Blocks | `<div class="code-container">` | Top bar with filename/language and copy button, wrapper for `<pre><code>`. |
| Detailed APIs | `<details class="accordion">` | Collapsible headers for payloads, schemas, or secondary details. |
| Diagrams | `<div class="diagram-wrapper">` | Centered wrapper containing SVG or dynamic `<pre class="mermaid">` canvas. |

---

## Design System (Sleek Modern Theme)

Embed this CSS block into the `<style>` tag of the HTML document. It features CSS variables for smooth light/dark transitions, fluid typography, and premium micro-interactions.

```css
:root {
  /* Fonts */
  --font-display: 'Plus Jakarta Sans', system-ui, -apple-system, sans-serif;
  --font-body: 'Inter', system-ui, -apple-system, sans-serif;
  --font-mono: 'JetBrains Mono', 'Fira Code', monospace;

  /* Colors (Light Theme Default) */
  --bg-primary: #f8fafc;
  --bg-secondary: #ffffff;
  --bg-tertiary: #f1f5f9;
  --text-primary: #0f172a;
  --text-secondary: #475569;
  --text-muted: #94a3b8;
  --border-color: #e2e8f0;
  
  --primary: #2563eb;
  --primary-hover: #1d4ed8;
  --primary-light: #eff6ff;
  
  /* Statuses */
  --status-draft: #e2e8f0; --status-draft-text: #475569;
  --status-review: #dbeafe; --status-review-text: #1e40af;
  --status-approved: #dcfce7; --status-approved-text: #166534;
  --status-deprecated: #fee2e2; --status-deprecated-text: #991b1b;
  
  /* Callouts */
  --callout-info: #3b82f6; --callout-info-bg: #eff6ff;
  --callout-tip: #10b981; --callout-tip-bg: #ecfdf5;
  --callout-warning: #f59e0b; --callout-warning-bg: #fffbeb;
  --callout-danger: #ef4444; --callout-danger-bg: #fef2f2;

  --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
  --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
  --transition-speed: 0.2s;
}

[data-theme="dark"] {
  /* Colors (Dark Theme Override) */
  --bg-primary: #090d16;
  --bg-secondary: #0f172a;
  --bg-tertiary: #1e293b;
  --text-primary: #f8fafc;
  --text-secondary: #cbd5e1;
  --text-muted: #64748b;
  --border-color: #334155;
  
  --primary: #3b82f6;
  --primary-hover: #60a5fa;
  --primary-light: #1e293b;

  --status-draft: #334155; --status-draft-text: #cbd5e1;
  --status-review: #1e3a8a; --status-review-text: #93c5fd;
  --status-approved: #064e3b; --status-approved-text: #86efac;
  --status-deprecated: #7f1d1d; --status-deprecated-text: #fca5a5;

  --callout-info: #60a5fa; --callout-info-bg: #172554;
  --callout-tip: #34d399; --callout-tip-bg: #064e3b;
  --callout-warning: #fbbf24; --callout-warning-bg: #78350f;
  --callout-danger: #f87171; --callout-danger-bg: #7f1d1d;
}

/* Modern Layout */
body {
  font-family: var(--font-body);
  background-color: var(--bg-primary);
  color: var(--text-primary);
  margin: 0;
  padding: 0;
  display: flex;
  min-height: 100vh;
  line-height: 1.625;
  transition: background-color var(--transition-speed), color var(--transition-speed);
}

.toc-sidebar {
  width: 280px;
  position: sticky;
  top: 0;
  height: 100vh;
  overflow-y: auto;
  border-right: 1px solid var(--border-color);
  background-color: var(--bg-secondary);
  padding: 2rem 1.5rem;
  box-sizing: border-box;
}

.main-content {
  flex: 1;
  max-width: 860px;
  padding: 3rem 4rem;
  margin: 0 auto;
}

@media (max-width: 1024px) {
  body { flex-direction: column; }
  .toc-sidebar { width: 100%; height: auto; position: relative; border-right: none; border-bottom: 1px solid var(--border-color); }
  .main-content { padding: 2rem 1.5rem; }
}
```

---

## Interactive Components (Vanilla JS)

Always embed the following lightweight script tags at the end of the `<body>` element.

### 1. Light/Dark Theme Toggler
Add a button element inside the sidebar or header:
```html
<button id="theme-toggle" aria-label="Toggle Theme" class="btn-theme-toggle">
  <span class="sun-icon">☀️</span><span class="moon-icon">🌙</span>
</button>
```
Script:
```javascript
const themeToggle = document.getElementById('theme-toggle');
const savedTheme = localStorage.getItem('theme') || (window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light');

document.documentElement.setAttribute('data-theme', savedTheme);

themeToggle.addEventListener('click', () => {
  const currentTheme = document.documentElement.getAttribute('data-theme');
  const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
  document.documentElement.setAttribute('data-theme', newTheme);
  localStorage.setItem('theme', newTheme);
});
```

### 2. Copy Code to Clipboard
Allows copying of any code block with visual feedback.
Script:
```javascript
document.querySelectorAll('.code-container').forEach(container => {
  const code = container.querySelector('code').innerText;
  const button = container.querySelector('.copy-btn');
  button.addEventListener('click', () => {
    navigator.clipboard.writeText(code).then(() => {
      button.innerText = 'Copied!';
      button.classList.add('copied');
      setTimeout(() => {
        button.innerText = 'Copy';
        button.classList.remove('copied');
      }, 2000);
    });
  });
});
```

### 3. Scroll-Spy Navigation
Tracks section headers and highlights corresponding items in the sidebar TOC.
Script:
```javascript
const sections = document.querySelectorAll('section[id]');
const navLinks = document.querySelectorAll('.toc-link');

const observerOptions = {
  root: null,
  rootMargin: '0px 0px -60% 0px',
  threshold: 0
};

const observer = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      const activeId = entry.target.getAttribute('id');
      navLinks.forEach(link => {
        link.classList.toggle('active', link.getAttribute('href') === `#${activeId}`);
      });
    }
  });
}, observerOptions);

sections.forEach(section => observer.observe(section));
```

### 4. Interactive Database/API Table Search
Add a simple text input before large tables to filter rows dynamically:
```html
<input type="text" class="table-search" placeholder="Filter schema properties..." data-target="my-table-id" />
```
Script:
```javascript
document.querySelectorAll('.table-search').forEach(input => {
  input.addEventListener('input', (e) => {
    const query = e.target.value.toLowerCase();
    const tableId = e.target.getAttribute('data-target');
    const rows = document.querySelectorAll(`#${tableId} tbody tr`);
    
    rows.forEach(row => {
      const match = Array.from(row.cells).some(cell => cell.innerText.toLowerCase().includes(query));
      row.style.display = match ? '' : 'none';
    });
  });
});
```

### 5. Mermaid.js Diagram Rendering
Include script from CDN and auto-render on page load:
```html
<script src="https://cdn.jsdelivr.net/npm/mermaid/dist/mermaid.min.js"></script>
<script>
  mermaid.initialize({
    startOnLoad: true,
    theme: document.documentElement.getAttribute('data-theme') === 'dark' ? 'dark' : 'default',
    securityLevel: 'loose'
  });
</script>
```

---

## Print Stylesheet

Ensure the document exports beautifully to a physical page or PDF by embedding:

```css
@media print {
  body {
    background: #ffffff !important;
    color: #000000 !important;
    flex-direction: column !important;
  }
  .toc-sidebar, #theme-toggle, .copy-btn, .table-search {
    display: none !important;
  }
  .main-content {
    max-width: 100% !important;
    padding: 0 !important;
  }
  h1, h2, h3 {
    page-break-after: avoid;
  }
  section {
    page-break-inside: avoid;
    margin-bottom: 2rem;
  }
  pre, code {
    background-color: #f1f5f9 !important;
    color: #000000 !important;
    border: 1px solid #cbd5e1 !important;
    page-break-inside: avoid;
    white-space: pre-wrap !important;
  }
}
```

---

## Pre-Export Checklist

Before delivering a compiled living-spec HTML file, make sure to verify:
- [ ] **No truncated details:** All fields, exceptions, endpoints, and caveats from markdown remain intact.
- [ ] **No code blocks in sidebar:** Sidebar has only section names and clean jumping links.
- [ ] **Dynamic Mermaid:** Valid Mermaid diagrams render correctly without raw code spilling onto the page.
- [ ] **Theme consistency:** Light/Dark toggle swaps colors on all background cards, callouts, and code blocks cleanly.
- [ ] **Aesthetic direction:** The design uses premium font pairings (e.g. Outfit + Inter) instead of browser-default serif/sans-serif fonts.
