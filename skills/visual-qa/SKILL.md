---
name: visual-qa
description: "Launches the local app and runs an automated visual, console, and responsive QA audit using Antigravity's built-in browser at desktop and mobile viewports. Use before finishing any frontend task."
---

# Visual & Browser QA Audit

Run this procedure after `npx tsc --noEmit`, `npm run lint`, and `npm run build` succeed cleanly on any web UI task.

## Step 1: Launch Local Server Cleanly
- Verify no conflicting dev server is already occupying the target port, or start a clean Vite/Next dev server as a daemon (`IsDaemon: true`) bound to `127.0.0.1` and confirm HTTP `200` on startup.

## Step 2: Inspect Desktop (`1440x900`) & Mobile (`390x844`) via Browser Subagent
Delegate live visual inspection immediately to the `browser` subagent (`Model: "flash"` unless specified otherwise) with explicit instructions to check both desktop and mobile viewports on the local URL:
- **Layout & Overflow:** Verify zero horizontal scrollbar (`document.documentElement.scrollWidth <= window.innerWidth`), no clipped headings, no overlapping sticky headers or floating controls.
- **Asset & Frame Integrity:** Verify images, SVGs, canvases, and third-party map/embed iframes render cleanly without broken placeholders or console errors.
- **Anti-Slop Check:** Visually confirm absence of forbidden gradients, floating blobs, glassmorphism blur shells, low-contrast text, or uneven sibling spacing.
- **Interactive Completeness:** Click through search bars, filter tabs/pills, sort selectors, list/map toggles, detail drawers or modals (verify `Escape` key dismissal), submission forms, and mobile drawer/hamburger navigation.
- **Runtime Hygiene:** Confirm zero uncaught page errors, zero failed internal asset fetches (`4xx`/`5xx`), and zero React hydration or warning errors in browser console output.

## Step 3: Remediate & Re-Verify
- Fix every reported visual, responsive, accessibility, or runtime issue in source code.
- Re-run `npx tsc --noEmit`, `npm run lint`, and `npm run build`, then re-inspect affected views in the browser subagent.

## Step 4: Clean Up QA Processes
- Terminate temporary background dev servers launched solely for verification using `manage_task` (`kill`) unless the user explicitly requested keeping the local preview live.
