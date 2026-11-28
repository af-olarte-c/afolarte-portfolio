#!/usr/bin/env bash
# Local gates for afolarte-portfolio. Run from the repo root or any worktree of it.
# Usage: .claude/scripts/verify-local.sh [--e2e]
#
# Gates copied from .github/workflows/ci.yml (same order): tsc, eslint, prettier check,
# jest --coverage (100% threshold in jest.config.ts), next build. CI also runs Playwright and
# Lighthouse; pass --e2e to run Playwright locally (it starts `yarn dev` itself).
# Stops at the first failing gate; exits non-zero on failure.
set -uo pipefail

root=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "verify-local: not in a git repo" >&2; exit 2; }
cd "$root"
echo "verify-local: afolarte-portfolio @ $(git rev-parse --short HEAD) ($(git branch --show-current))"

fail=0
step() { [ $fail -eq 0 ] || return 0; echo; echo "== $1"; shift; "$@" || fail=1; }

step "tsc --noEmit"            yarn type-check
step "eslint"                  yarn lint
step "prettier --check"        yarn format:check
step "jest --coverage (100%)"  yarn test:coverage --silent
step "next build"              yarn build
[ "${1-}" = "--e2e" ] && step "playwright" yarn test:e2e

echo
[ $fail -eq 0 ] && echo "verify-local: PASS" || echo "verify-local: FAIL"
exit $fail
