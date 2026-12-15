# Solo AI Engineering Playbook

Living reference documenting the engineering principles, mental models, and workflow design behind this setup.

---

## 1. Two-Model Solo Architecture

This workflow splits cognitive work across two distinct roles:

| Layer | Harness | Role | Strength |
| :--- | :--- | :--- | :--- |
| **Orchestrator / Architect** | AGY (Frontier model) | Explore, audit, design, decompose, review diffs, make decisions | High reasoning, low hallucination, architectural judgment |
| **Executor / Builder (Primary)** | OpenCode (`muse-ember-1.1-free`, `variant: "max"`) | Default for well-scoped tasks once the plan is clear: bounded multi-file edits, feature wiring, research, boilerplate, tests/QA, docs | Fast, free, high throughput under clear constraints |
| **Executor / Builder (Escalation)** | DeepSeek Harness (`dsh` ACP, DeepSeek V4.1 Flash 1214 via OpenCode Go) | Hard/ambiguous debugging, deep refactors, tricky FFI/concurrency/perf bugs, or when Muse gets stuck | Native append-only cache, parallel tool calling, highest benchmark score for DeepSeek |

**Rule of separation:** Keep each harness's skill list strictly scoped to its role. Do not load executor-only tools (`ardia`, `screenfast`, `tdd`) into the orchestrator, and do not load orchestrator-only skills (`review`) into the executor.

---

## 2. Prompt Bias vs. Execution Constraints

A key distinction drawn from practical prompt engineering (`gotors.dev/blog/prompt-bias`) and frontier agent research:

### Phase A — Discovery & Architecture (Frontier): **Zero Bias**
- Never anchor a frontier model with premature solutions, stack names, or step-by-step recipes.
- Provide only:
  1. **Goal:** What must be true in the world when this works.
  2. **Expected behavior:** Normal cases, edge cases, failure behavior, and real data.
  3. **Rejection criterion:** What is non-negotiable (e.g., *"if it breaks API compatibility, discard it"*).
  4. **Empirical demand:** Ask the model to *"prove empirically"* or benchmark before recommending.

### Phase B — Implementation (Executor): **Maximum Rigor**
- Once the architecture is decided, **never leave an executor unconstrained**—unconstrained fast models produce plausible-looking slop and over-engineering.
- Delegation briefs must be tight and deterministic:
  - Exact objective & target file paths
  - Hard invariants & type contracts
  - Explicit verification command (test, typecheck, lint, or benchmark)

---

## 3. The Inverse Trust Pyramid & 70% Verification (`@poteto`)

From Lauren Tan (`@poteto`, `poteto.fyi`, *"All Code Is Slop (Except Mine)"*):

> **Slop is an environment problem, not a model problem.** Running agents in a repo with weak types, no linters, and slow CI only multiplies slop faster.

### The Inverse Trust Pyramid (strongest → weakest)
1. **Types, Compiler & Architecture (0 tokens):** Make invalid states unrepresentable.
2. **Linters, Tests, Hooks & CI/CD (0 tokens):** Automated, deterministic gates that run locally and in CI.
3. **Skills (`SKILL.md`, on-demand tokens):** Progressive disclosure—only frontmatter loads at boot; instructions load only when triggered.
4. **Prose Rules (`GEMINI.md` / `AGENTS.md`, always-on tokens):** Last resort. Keep brutally short.

### The 3-Bucket Audit for Any Prose Rule
1. **Already in code or discoverable?** → Delete it.
2. **Mechanically enforceable by a compiler, linter, or test?** → Convert it into a check and delete the prose.
3. **Irreducible judgment call?** → Keep in 1 concise line.

### Empirical Evidence on `AGENTS.md` (ETH Zurich, Feb 2026)
Benchmarking 438 real tasks (SWE-bench Lite + AGENTbench) across Claude Code, Codex, and Qwen showed:
- **Auto-generated `AGENTS.md` files hurt success rates (~-3%) and raise token cost by +20%** due to over-exploration and noise.
- **Minimal, human-curated files help modestly (~+4%)** only when restricted to **non-discoverable** facts (exact commands, tooling gotchas, hard invariants).
- **Rule:** Never auto-generate `AGENTS.md` for new repos. Start empty (or with 5–10 lines of exact commands) and grow only by real friction—preferring a test/lint/type over prose.

### The 70% Verification Ratio
High-reliability agent teams invert the generation/verification ratio: spend **~70% of agent effort on verification** (types, unit/property tests, runtime probes, diff reviews) and ~30% on generation.

---

## 4. Harness Engineering & TDD (Mitchell Hashimoto, Simon Willison, Kent Beck)

- **Harness Engineering (Hashimoto):** Every time an agent or a release fails, do not stop at fixing the bug or appending a markdown note. Add a **deterministic guardrail** (a regression test, lint rule, type constraint, or pre-push check) so that class of failure becomes mechanically impossible next time. Guardrails compound.
- **Red-Green TDD (Willison & Beck):** AI models are over-confident and write plausible bugs. For non-trivial logic and bug fixes, force the executor to write a failing test first, make it pass, then refactor.
- **Limiting Step Focus (Andy Grove / `poteto.fyi`):** Always identify and optimize the bottleneck in your personal pipeline. Fixing a slow/flaky CI/CD and release loop multiplies output across every project.

---

## 5. Solo Trunk-Based Development & <2-Minute CI/CD

Enterprise PR workflows exist to solve **team coordination**, not solo quality. Working solo without PRs is faster **only if** you replace the PR gate with a fast local + remote harness:

1. **Trunk-Based Workflow:** Work on `main` (or <24h short-lived branches) with feature flags for incomplete work.
2. **Local Pre-Push Gate (<30 seconds):** Catch 95% of errors before code ever leaves your machine:
   - Fast linter/formatter (Biome, Ruff, etc.)
   - Typecheck (`tsc --noEmit`, `mypy`, `cargo check`)
   - Fast unit/smoke tests
3. **Local Pre-Release Review:** Run the `review` skill (Frontier) on `git diff <last-tag>..HEAD` before tagging or deploying.
4. **Remote CI (<2 minutes):**
   - Aggressive dependency caching
   - **Fail fast:** run lint + typecheck before builds or Docker images
   - Parallelize independent jobs
   - **Build once, promote anywhere:** never rebuild differently on the server
5. **Safe Releases:**
   - Instant 1-click/CLI rollback (e.g., Vercel deployments, immutable image tags)
   - **Expand-and-contract** for DB migrations (never drop columns still used by live code)
   - Lightweight error tracking / uptime alerts (Sentry, Better Stack) since there is no QA team

---

## 6. Skill Design & MCP Minimalism (`mattpocock/skills`, `@theo`)

- **Progressive Disclosure:** Frontmatter (`name` + `description`) is a *context pointer*. Front-load the leading verb/noun, list one trigger per distinct branch, and avoid synonyms or contradictions.
- **Model-Agnostic Skills (`@theo`):** Never hardcode model names inside skills. Keep model routing in `global-GEMINI.md`.
- **Natural 1-Word Names:** Name skills after what you actually say while working (`ci`, `debug`, `review`, `tdd`, `landing`, `deploy`, `report`).
- **CLI-First, Minimal MCPs:** Every active MCP injects tool schemas on every turn. Prefer fast CLIs (`gh`, `vercel`, `ardia`, `just`) over MCP servers unless persistent state or complex auth genuinely justifies an MCP.

---

## 7. Daily Field Guide (Quick Reference)

### When to open a new thread (Orchestrator Mode)
Because subagents absorb the messy logs, file reads, and test loops, your Frontier thread stays much cleaner than a single-agent chat:
- **Stay in the same thread:** consecutive tasks in the same repo/session while cache is warm and the parent thread is clean.
- **Open a new thread:** starting an unrelated milestone, returning after a long break (cache already expired), or after several failed/contradictory design pivots.
- **Never manually `/compact`:** let the harness handle it.

### Scenario Cheatsheet

| What you want to do | Step 1 (You → Frontier / AGY) | Step 2 (Execution / Skills) | Step 3 (Gate before push) |
| :--- | :--- | :--- | :--- |
| **New project** | Describe goal, behavior, real data & rejection criteria (zero bias). Use `/grill-me` if unsure. | Delegate scaffold + core vertical slice to OpenCode. Run `ci` early (`pre-push` + fast CI). | Start without `AGENTS.md` (or 5 lines of commands only). |
| **New feature** | Describe desired behavior & constraints. Frontier designs plan. | Delegate to OpenCode (`tdd` for critical logic). OpenCode verifies locally, **never pushes**. | Quick check for small changes; `review` for full features. |
| **Fix a bug / regression** | Share symptom & reproduction context. | Delegate with `debug` (reproducible loop → root cause → regression test). | Confirm regression test exists; harden harness if needed. |
| **Optimize / benchmark** | State current metric, target metric & rejection criterion (*"prove empirically"*). | OpenCode benchmarks before/after; use `report` if you want a visual comparison. | Keep only changes backed by real numbers. |
| **Fix slow CI / release failures** | Run `ci` on the repo. | Move checks to local `pre-push` (<30s), optimize CI (<2 min), prune bloated `.md` files. | Verify wall-clock time locally. |
| **Ship / Release** | Ask Frontier for `review` on `git diff <last-tag>..HEAD`. | Clear any **Blocker** findings. | `git push` (triggers `pre-push` → CI) → `deploy` if web app. |
| **Evaluate new AI article/tool** | Open an agent inside `~/ai` and paste the link/text. | `~/ai/AGENTS.md` runs empirical audit (**Adopt / Adapt / Reject**). | Apply minimal diff only if approved; run `./install.sh` if skills changed. |

