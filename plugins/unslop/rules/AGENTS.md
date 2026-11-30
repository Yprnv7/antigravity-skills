# Anti-Slop Design & UI Craft Rules

These rules apply unconditionally to every UI, frontend, web application, component, and design task built from this point forward.

## Hard Exclusions (Never Use)

Avoid all of the following patterns exclusively:

1. No purple-to-blue gradients (on backgrounds, buttons, cards, badges, or nav states).
2. No gradient hero text or gradient logos.
3. No emojis in headings (or decorative emojis inside labels, buttons, tabs, or status pills).
4. No Inter font defaulted everywhere. Pick intentional typography suited to the product world.
5. No colored left-border accent cards (`border-l-4` stripe patterns).
6. No glassmorphism cards (`backdrop-filter: blur` frosted card shells with glow shadows).
7. No low-contrast dark mode (text and borders must have deliberate contrast and readable luminance steps).
8. No three icon boxes in a row (cookie-cutter symmetric 3-card feature grids).
9. No pill badge above the headline (like "New", "Introducing v2", or sparkle eyebrow pills).
10. No Lucide icons scattered everywhere (keep iconography minimal, single-stroke, muted, or omit where text and layout stand on their own).
11. No untouched default shadcn component styling dropped in verbatim.
12. No scroll-triggered section fade-ins (`reveal on scroll` wrappers).
13. No cursor-following light beams or spotlight gradients.
14. No hover effects that reduce opacity or make buttons fade out (`hover:opacity-80`); use crisp surface, border, or contrast shifts.
15. No inconsistent or arbitrary spacing; keep rhythm strict on a 4px scale with matching sibling gaps and padding.
16. No em dashes everywhere (avoid em dashes in UI copy, headings, labels, and documentation).
17. No generic buzzword copy ("supercharge", "seamless", "unlock", "magic", "revolutionize", "AI-powered", "next-gen").
18. No serif italics used for accent words inside display headlines.
19. No Space Grotesk paired with Instrument Serif.
20. No SVG noise or grain texture overlays stretched over gradients.

## Proactive Unslop Workflow

- Before building or redesigning any UI screen, read and apply the bundled `unslop` skill (`skills/unslop/SKILL.md` and `references/signs.md`, `references/tokens.md`, `references/visuals.md`).
- Where a downstream skill instruction conflicts with the Hard Exclusions above (for example falling back to Lucide icons by default), the Hard Exclusions above always win.
- Derive palette tint, typography, layout composition, and one concrete visual focal moment directly from the product domain rather than defaulting to templates.
- Do not build new projects or modify application code unless explicitly prompted by the user.
