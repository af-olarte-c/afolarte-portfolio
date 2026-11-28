# Project brief rules — afolarte-portfolio

Pasted into every agent brief after the andy-kit core fixed lines (`/andy-kit:brief`). Project facts only.

## Where work happens

- Repo: `/home/leforjer/afolarte-portfolio` on `main` (solo project: no branches, no worktrees, no PRs).
  Only one code-writing agent at a time.
- Requirements: Andy's text verbatim (`.planning/` is read-only history).
- No standing yes: `main` auto-deploys to production on Vercel, so every push needs Andy's yes.
- Gates: `/home/leforjer/afolarte-portfolio/.claude/scripts/verify-local.sh` (tsc → eslint → prettier
  --check → jest --coverage 100% → next build; `--e2e` adds Playwright when UI changes).

## Fixed lines (project)

- Commits follow Conventional Commits.
- Atomic Design layer rules in `CLAUDE.md` (atoms props-only; fetching only in organisms/pages).
- Exported functions declare return types; `import type` for type-only imports; no `any`.
- Site content in English. WCAG 2.1 AA (keyboard, focus, contrast, 44px targets).
- Next.js 16: read the relevant page in `node_modules/next/dist/docs/` before writing Next.js code.

## Tests

- Jest 30 + React Testing Library, jsdom. `Foo.tsx` → `Foo.test.tsx` next to it. 100% coverage;
  `src/app/**` is excluded by `jest.config.ts` and covered by Playwright (`e2e/*.spec.ts`).
