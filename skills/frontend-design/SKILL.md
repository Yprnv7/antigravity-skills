---
name: frontend-design
description: "Creates distinctive, studio-grade frontend interfaces aligned with unslop discipline, deliberate hierarchy, typography, micro-interactions, and responsive craft. Use when designing landing pages, dashboards, directories, or interactive web apps."
---

# Unified Frontend Design & Craft Workflow

This skill combines greenfield frontend systems engineering with the `unslop` design methodology and the 20 hard exclusions defined in `AGENTS.md` (`/Users/py/.gemini/config/plugins/unslop/rules/AGENTS.md`). Both apply unconditionally on every UI task.

## 1. Non-Negotiable Exclusions (`AGENTS.md`)
Before sketching or coding, rule out all 20 anti-slop patterns:
- No purple-to-blue gradients, radial washes, blurred ambient blobs, or grain overlays over gradients.
- No gradient hero text or gradient wordmarks.
- No emojis in headings, nav items, buttons, tabs, or badges.
- No `Inter` everywhere and no `Space Grotesk` paired with `Instrument Serif`.
- No colored left-border cards (`border-l-4`) or frosted glassmorphism shells (`backdrop-filter: blur`).
- No low-contrast dark mode.
- No three icon boxes in a row or pill eyebrow badges above headlines.
- No `lucide-react` icons scattered everywhere (omit decorative icons; if a functional glyph is necessary, keep a uniform minimal 1px-1.5px stroke set in neutral text color).
- No untouched shadcn defaults, scroll-triggered section fade-ins, or cursor-following spotlight beams.
- No button hover effects that fade opacity (`hover:opacity-80`), no serif italics for emphasis, no generic buzzword copy, and no em dashes.

## 2. Five-Line Aesthetic Direction (`unslop`)
Write five concise lines derived strictly from the product world before coding:
1. **Product:** Plain one-sentence statement of what it does and who uses it.
2. **Character:** Two or three concrete adjectives (avoid hollow words like modern, sleek, clean, or premium).
3. **World:** The physical material or environment the software belongs to (paper/ink, precision instruments, architectural drafting, archival ledger).
4. **Moments:** One or two places carrying rich visual weight (a detailed interactive map, real chart, or high-craft product object) while keeping surrounding chrome quiet.
5. **Signature:** One understated, recurring detail tailored to the product.

## 3. Nine-Pass Execution Order & Responsive Polish
Build and refine interfaces in strict sequence so foundations hold before decoration:
1. **Spacing:** Lock every padding, gap, margin, and height onto a 4px grid (`gap-6`, matching padding across sibling cards, denser nav rows `32px-36px`). Keep containers aligned to `max-w-7xl mx-auto px-4 sm:px-6 lg:px-8` unless designing a full-viewport canvas tool.
2. **Color:** Build one neutral ramp tinted subtly toward the product world, 3 clear text roles (primary, secondary, muted) meeting WCAG AA contrast, and one semantic accent used sparingly. Depth comes from crisp hairline borders and clean surface steps.
3. **Icons:** Remove decorative icons cleanly. Align remaining functional glyphs inside uniform fixed boxes alongside labels.
4. **Copy:** Write literal, domain-specific headlines and buttons without exclamation marks, hype adjectives, trailing periods on short UI labels, or placeholder data.
5. **Type:** Pair one characterful UI typeface with an optional tabular monospace font (`tabular-nums`) for data figures. Use size and neutral contrast for hierarchy rather than heavy 800-900 weights or negative tracking on body copy.
6. **Layout:** Compose the first screen cleanly without dead vertical bands. Prefer intentional splits or anchored product surfaces over stacked generic templates. Stack cleanly down to `390px` mobile with at least `11px` readable text and zero horizontal overflow.
7. **Details:** Match nested border radii (`innerRadius = outerRadius - padding`, controls `8px-10px`, cards `12px-16px`), quiet text/mono counts instead of loud pills, and clear focus rings.
8. **Visuals:** Replace filler shapes with genuine rendered product views, working data visualizations, or authentic imagery masked cleanly into the ground.
9. **Motion:** Use fast, purposeful transitions (`200ms` ease-out) limited to `color`, `background-color`, `border-color`, `transform`, and `opacity` on surface/focus/press states. Avoid looping pulses on static elements and avoid scaling cards heavily on hover.
