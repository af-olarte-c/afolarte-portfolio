# Plantilla de encargo (brief) para agentes — afolarte-portfolio

Todo trabajo pesado (leer mucho código, construir, revisar, QA) va a un agente en segundo plano con este
encargo. El encargo es TODO lo que el agente sabe: autocontenido, con rutas absolutas.

```
TASK: <el resultado en una línea, no los pasos>
REQUIREMENT: <texto de Andy o id de .planning/REQUIREMENTS.md, pegado textual con sus criterios>
WHERE: /home/leforjer/afolarte-portfolio on `main` (solo project: no branches, no worktrees). Only one code-writing agent at a time.
SCOPE: un requisito, una capa. Archivos esperados (máx. N): <lista>
INHERITED STATE (re-verify, don't trust): <lo que sé hoy y cómo lo medí>
DO: <pasos mínimos> · STOP WHEN: <condición de parada>
GATES: /home/leforjer/afolarte-portfolio/.claude/scripts/verify-local.sh debe dar PASS
       (tsc → eslint → prettier --check → jest --coverage 100% → next build; --e2e si toca UI)
REPORT: ≤ 15 líneas: qué cambió (archivo:línea), gates con su salida real, qué quedó abierto
```

## Líneas fijas (pegar en cada encargo)

- Never skip hooks (`--no-verify` or similar). Never weaken a gate: no suppressions, skips, thresholds,
  coverage exclusions (`collectCoverageFrom`, `/* v8 ignore */`, `istanbul ignore`), `eslint-disable`,
  `@ts-ignore`/`@ts-expect-error`, `.skip`/`.only`.
- No AI attribution in commits (no Co-Authored-By Claude, no Claude-Session, no claude.ai links).
- Commit in logical groups, in English, Conventional Commits. Do NOT push.
- Everything in the foreground, no subagents.
- Mutate every new test once (break the code it covers) and quote the real failure message.
- Nothing "deferred" or "known limitation": fix it or stop and say why.
- Atomic Design layer rules in `CLAUDE.md` (atoms props-only; fetching only in organisms/pages).
- Content in English. WCAG 2.1 AA (keyboard, focus, contrast, 44px targets).
- Next.js 16: read the relevant page in `node_modules/next/dist/docs/` before writing Next.js code.
- If you find <X> (a decision not written here, a conflict, missing code): STOP and describe it.

## Tests

- Jest 30 + React Testing Library, jsdom. `Foo.tsx` → `Foo.test.tsx` next to it. 100% coverage;
  `src/app/**` is excluded by `jest.config.ts` and covered by Playwright (`e2e/*.spec.ts`).
