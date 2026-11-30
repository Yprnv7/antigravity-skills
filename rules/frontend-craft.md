---
trigger: glob
globs: "*.tsx, *.jsx, *.css, *.html, *.vue, *.svelte"
description: "Structural layout rhythm, accessibility, interactive completeness, and AGENTS.md anti-slop precedence for frontend files."
---

# Frontend Craft Standards

## 1. Anti-Slop Aesthetics Precedence (AGENTS.md Exclusive Authority)
- Follow the 20 hard exclusions in `AGENTS.md` (`~/.gemini/config/plugins/unslop/rules/AGENTS.md`) unconditionally for typography, color palettes, borders, surfaces, icons, copy tone, and motion.
- Derive palette tint, surface contrast, and typography directly from the product domain rather than falling back to one fixed gray/pill template or defaulting to `Inter`, `Space Grotesk + Instrument Serif`, or `lucide-react` everywhere.
- Never use em dashes in UI copy, headings, labels, tooltips, or documentation.

## 2. Structural Layout Rhythm
- Keep page containers bounded to `max-w-7xl mx-auto px-4 sm:px-6 lg:px-8` unless the product is an edge-to-edge interactive instrument or full-bleed canvas.
- Enforce a strict 4px spacing grid (`gap-6`, matching padding across sibling cards, and consistent vertical section cadence such as `py-12` to `py-20`).
- Maintain accessible WCAG AA contrast across text, muted labels, borders, and active controls on both light and dark themes.

## 3. Interactive Completeness & Restraint
- **Zero Dead UI:** Every rendered button, search field, filter control, tab, modal, and slide-over drawer must connect to live working state, support `Escape` key dismissal where applicable, and show crisp inline empty, loading, or confirmation states.
- **Zero Unsolicited Clutter:** Do not add elapsed timers, stopwatches, fake live tickers, or heavy unrequested charting libraries unless explicitly part of the spec.
- **Crisp Feedback:** Keep transitions named and fast (`200ms` ease-out on color, surface, border, or transform) without reducing button opacity on hover or triggering scroll fade-ins.
