---
name: ci
description: Audit or implement a fast solo CI/CD pipeline, local pre-push hooks, linters, typecheckers, and release guardrails. Use when asked to set up CI, speed up slow pipelines, fix release failures, or harden a repo's engineering harness.
---

# Solo CI & Harness Engineering

Build deterministic guardrails so bugs are caught locally in seconds and remote CI finishes in under 2 minutes.

## Core Principles (Inverse Trust Pyramid)

Push enforcement as far down into deterministic tooling as possible:
1. **Types & compiler** (strict mode, zero implicit escapes)
2. **Fast local linter/formatter** (Biome, Ruff, Clippy, etc.)
3. **Local `pre-push` gate (<30s)** — never use remote CI as a debugger
4. **Remote CI (<2 min)** — clean-room verification & immutable release artifact

## Audit & Implementation Steps

1. **Inspect the repo first:** Detect language, package manager, build/test scripts, existing hooks (`.git/hooks`, Husky, Lefthook, pre-commit), and CI workflows (`.github/workflows/`). Measure current runtimes if CI already exists.
2. **Establish a single local verify command:** Add or standardize one fast command (e.g. `npm run verify`, `just check`, `make check`) running in **fail-fast order**:
   - Format & lint (fast tool only)
   - Typecheck (`tsc --noEmit`, `mypy`, `cargo check`)
   - Fast unit/smoke tests
3. **Wire a local `pre-push` hook (<30s):** Run the local verify command automatically before push. Keep `pre-commit` ultra-light (or skip it) so committing stays frictionless; put the real gate on `pre-push`.
4. **Optimize remote CI (<2 min):**
   - Trigger on `push` to `main` (solo trunk-based) and tags/releases as needed.
   - Cache dependencies aggressively (package manager store, build cache).
   - **Fail fast:** run lint + typecheck before expensive builds, Docker images, or E2E tests.
   - Parallelize independent jobs.
   - Pin runtime versions so local and CI environments match.
5. **Harden releases:**
   - **Build once, promote anywhere:** never rebuild differently on the target server.
   - Ensure an instant rollback path (deployment alias, previous immutable image tag).
   - Separate destructive DB migrations from code deploys (expand-and-contract).
   - Add a post-deploy smoke check (e.g., `curl` health endpoint).
6. **Audit repo markdown context (`AGENTS.md` / `CLAUDE.md` / `GEMINI.md`):** If present, classify every rule into 3 buckets:
   - Already in code or discoverable → **delete**.
   - Mechanically enforceable → **convert into a type, lint rule, test, or CI check, then delete the prose**.
   - Non-discoverable command or hard invariant → **keep in 1 concise line**.
7. **Harness rule for every future failure:** Whenever a release or agent change breaks something, add a deterministic check (regression test, lint rule, or CI assertion) so that failure class cannot recur.

## Verification

- Run the local verify command end-to-end and report exact wall-clock time.
- Confirm the `pre-push` hook is executable and triggers cleanly.
- Validate CI workflow YAML syntax and confirm caching + fail-fast ordering are in place.
