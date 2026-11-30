---
trigger: model_decision
description: "Apply when scaffolding projects, designing TypeScript schemas, handling environment variables, or integrating external APIs and maps."
---

# Engineering & Architecture Standards

- **Strict Typing & Modularity:** Enable strict TypeScript (`strict: true`, zero `any`), separate seed/domain datasets into `src/data/`, extract reusable state and async logic into `src/hooks/`, isolate formatters/helpers into `src/utils/`, define contracts in `src/types/`, and keep components single-purpose.
- **Graceful Fallbacks:** External embeds, map widgets, and API-key features must inspect `import.meta.env` or `process.env` safely and render a clear, styled fallback panel with setup instructions when credentials are absent rather than showing broken iframes or runtime crashes.
- **Security & Quotas:** Never hardcode private secrets or paid credentials in tracked source code. Document all expected environment keys cleanly in `.env.example` and prefer lazy initialization for heavy embeds or map canvases on interaction where appropriate.
- **Repo Completeness:** Every new standalone scaffold includes `.gitignore`, `.env.example` (if env vars are used), a concise `README.md`, and an `MIT` `LICENSE` unless instructed otherwise.
