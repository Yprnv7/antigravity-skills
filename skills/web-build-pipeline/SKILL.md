---
name: web-build-pipeline
description: "End-to-end 4-step workflow for designing, building, and visually verifying production-grade websites in Google Antigravity. Use when starting a new web app or major redesign."
---

# Web Build Pipeline (4-Phase Workflow)

Execute every new web application or major frontend redesign through these 4 ordered phases.

## Phase 1: Discovery & Architecture Plan
1. Clarify critical ambiguities only if the goal, target user, or core flow cannot be inferred cleanly.
2. Before writing application code, verify library APIs (React, Next.js, Tailwind CSS, Vite, MapLibre, FastAPI, Supabase) via the `context7` MCP server rather than guessing from stale memory.
3. Produce a structured **Implementation Plan** covering:
   - Exact directory tree (`src/components/`, `src/data/`, `src/hooks/`, `src/types/`, `src/utils/`)
   - Strict TypeScript interfaces (zero `any`)
   - Component responsibility contracts and state ownership
   - Product-grounded design direction and tokens (aligned with `AGENTS.md` and `frontend-design`)
4. Pause for user confirmation if specs are open-ended; proceed directly when complete specs are given and building has been requested.

## Phase 2: Design System & Foundations
1. Read and apply the `frontend-design` skill together with `unslop` and the 20 hard exclusions in `AGENTS.md`.
2. Configure typography (no `Inter` everywhere, no `Space Grotesk + Instrument Serif`), domain-tinted neutral ramp, high-contrast ink tokens, 4px spacing scale, and Tailwind/CSS custom variables before authoring feature components.
3. Scaffold the base application shell (`Navbar`, `Footer`), environment template (`.env.example`), `.gitignore`, `README.md`, and `MIT` `LICENSE`.

## Phase 3: Modular Type-Safe Build
1. Implement section by section with `strict: true` TypeScript and zero `// TODO` stubs.
2. Populate realistic, domain-authentic seed data in `src/data/` (zero Lorem Ipsum or fake `[X]` placeholders).
3. Wire every control to live working state (`Escape` key dismissal on overlays, inline loading/empty states, toast or status confirmation, graceful API-key fallback views for maps/embeds).
4. Ensure desktop (`1440px`) and mobile (`390px`) responsive behavior across every component.

## Phase 4: Verification Loop
1. Run static verification in sequence:
   ```bash
   npx tsc --noEmit && npm run lint && npm run build
   ```
   Fix every error and warning until all commands exit with code `0`.
2. Execute the `visual-qa` skill against the live local app at `1440x900` and `390x844` using Antigravity's built-in browser subagent.
3. Fix any visual, console, or interaction defects found and re-verify before reporting completion.
