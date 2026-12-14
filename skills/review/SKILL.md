---
name: review
description: Review local git changes before pushing or releasing (solo PR replacement). Use when asked to review a diff, audit changes since a commit or tag, or sanity-check before a push or release.
---

# Solo Pre-Push / Pre-Release Review

Replaces team PR reviews for a solo developer. Audit the actual `git diff` ruthlessly so bugs, regressions, and slop never reach `main` or production.

## Scope Selection

Determine the diff range:
- Uncommitted + unpushed work: `git diff` and `git diff @{u}..HEAD` (or `main..HEAD`).
- Pre-release audit: `git diff <last-tag>..HEAD`.
- Explicit range if the user named a commit, branch, or tag.

Read the full diff and inspect surrounding files where context matters. Do not review from memory.

## Audit Axes

1. **Correctness, Edge Cases & Blast Radius:** Real bugs, null/empty/boundary states, race conditions, broken error handling, silent failures, or regressions beyond the diff (library internals, lifecycle/teardown, implicit callers grep misses). For risky small diffs, state and verify the single assumption safety depends on.
2. **Types, Architecture & Simplicity:** Weakened types (`any`, unsafe casts), leaked abstractions, unnecessary complexity, dead code, or duplicated logic.
3. **Verification & Tests:**
   - Did the relevant checks (typecheck, lint, tests) actually run and pass?
   - Are non-trivial logic changes or bug fixes covered by meaningful tests?
   - Flag low-value or redundant tests that only test mocks/implementation details.
4. **Release & Security Safety:** Exposed secrets/env vars, destructive DB migrations without expand-and-contract, missing env config, or breaking API changes.

## Output Format

Group findings strictly by severity—skip praise and filler:

- **Blocker (fix before push/release):** Exact `file:line`, what breaks, how to fix, and the proof (a short repro command/output when cheap, or the traced code path—mark unproven assumptions explicitly).
- **Should Fix:** High-leverage maintainability, perf, or test gap.
- **Nit (optional):** Max 3 brief items; omit if none matter.

End with a single verdict: **Ship** or **Hold** (with the exact blockers to clear).
