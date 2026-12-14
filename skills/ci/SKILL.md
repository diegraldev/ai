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
6. **Audit repo `.md` context & agent guides:** Inspect agent instruction files and markdown guides in the repo:
   - In agent instructions, classify every rule into 3 buckets: already in code/discoverable → **delete**; mechanically enforceable → **move to type/lint/test/CI (prove the check fails on a real violation first) and delete prose**; non-discoverable command or invariant → **keep in 1 line**. Remove obsolete team/PR ceremony in solo repos.
   - Flag stale, duplicate, or bloated docs/guides (do not delete product/architecture docs without user approval).
   - Explicitly report what was pruned, migrated, or flagged in `.md` files.
7. **Harness rule for every future failure:** Whenever a release or agent change breaks something, add a deterministic check (regression test, lint rule, or CI assertion), prove it fails on the past violation, and make lint/CI errors name the exact replacement (file, type, or function) so future agents self-correct in one shot.

## Verification

- Run the local verify command end-to-end and report exact wall-clock time.
- Confirm the `pre-push` hook is executable and triggers cleanly.
- Validate CI workflow YAML syntax and confirm caching + fail-fast ordering are in place.
