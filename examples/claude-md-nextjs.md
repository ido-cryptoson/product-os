# Project: [App Name]

## Architecture
- **Stack**: Next.js 14 (App Router), TypeScript, Prisma, PostgreSQL
- **Auth**: NextAuth.js v5
- **Styling**: Tailwind CSS
- **Deployment**: Vercel

## Directory Structure
```
src/
  app/           — App Router pages and layouts
  components/
    ui/          — Reusable primitives (Button, Input, etc.)
    features/    — Feature-specific components
  lib/           — Utilities, helpers, constants
  server/
    db/          — Prisma client, migrations
    api/         — Server actions and API logic
  types/         — Shared TypeScript types
tests/           — Mirror of src/ structure
docs/
  prds/          — Product Requirements Documents
  reviews/       — PRD review reports
  status/        — Feature status reports
```

## Code Standards
- TypeScript strict mode — no `any`, no `as` casts without comment
- Named exports only (no default exports except pages)
- Zod for all runtime validation (API inputs, env vars, form data)
- Error handling: return `{ success, data, error }` objects — don't throw
- Max function: 30 lines. Max file: 200 lines.
- Server components by default; 'use client' only when needed

## Naming Conventions
- Files: kebab-case (`user-profile.tsx`)
- Components: PascalCase (`UserProfile`)
- Functions: camelCase (`getUserById`)
- Constants: SCREAMING_SNAKE (`MAX_RETRIES`)
- Server actions: camelCase prefixed (`createUser`, `updateOrder`)

## Testing
- **Framework**: Vitest + React Testing Library
- **Run tests**: `npm run test`
- **Run lint**: `npm run lint`
- **Run types**: `npx tsc --noEmit`
- **Run format**: `npx prettier --write .`
- Every server action needs a test
- Minimum coverage: 80%

## Git Conventions
- Branches: `feat/name`, `fix/name`, `chore/name`
- Commits: `type(scope): description`
- No direct commits to main

## Product OS Workflow
- Every feature starts with `/create`
- No code without an approved PRD
- `/verify` must pass before `/dev`
- `/dev` builds task-by-task with tests
- `/test` validates before shipping
- `/status` for dashboard
