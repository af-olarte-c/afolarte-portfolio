# Lessons — afolarte-portfolio

Rules learned from real review findings. Builders read this before writing code; `andy-kit:review-lessons`
checks every diff against it. Add rules with `/andy-kit:learn`.

### L1 — No AI attribution in any commit, including session trailers

- Severity: BLOCK
- Why: commits are public on Andy's profile; `.husky/commit-msg` only catches `Co-Authored-By`.
- Case: 2026-11-28 — an unpushed commit carried a `Claude-Session: https://claude.ai/code/...` trailer; fixed with an amend before push.
- Check: `git log origin/main..HEAD --format=%B` has no `Claude-Session`, `claude.ai` or AI `Co-Authored-By`.

### L2 — Experience content is factual and current

- Severity: MAJOR
- Why: recruiters read it first; a stale or contradictory entry costs credibility.
- Case: 2026-11 — fixes for a stale concurrent-NVIDIA reference and the timeline order (lead with the current role).
- Check: entries in `src/lib/experienceContent.ts` are ordered newest first and match Andy's text.
