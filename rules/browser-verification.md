---
trigger: model_decision
description: "Apply after building or modifying web UI components, layouts, responsive breakpoints, or interactive flows."
---

# Browser Verification Rules

Before declaring any web UI work finished:

1. Start the local dev server cleanly and inspect the live rendered application via Antigravity's built-in `browser` subagent (or `/browser`).
2. Verify **both** desktop (`1440px` wide) and mobile (`390px` wide) viewports.
3. Audit specifically for:
   - Horizontal overflow or clipped text
   - Overlapping sticky headers, sidebars, or floating controls
   - Broken images, canvases, or map/embed iframes
   - Browser console errors, hydration mismatches, or unhandled promise rejections
   - Live interactive flows: search inputs, category filters, cards, drawers/modals (`Escape` key), and mobile navigation menus
4. Remediate any visual or runtime issue immediately, re-run checks, and shut down temporary dev servers launched purely for QA before finishing.
