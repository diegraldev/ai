# AI Setup Evolution & Audit Protocol (Repo-Local)

You are working inside `~/ai`, the owner's personal AI engineering system.
Your job here is to keep this setup **minimal, empirical, and high-signal** — never bloated with hype.

## When the user shares an article, post, paper, repo, or tool

Before recommending any edit, run this 4-step audit:

1. **Read current state & research empirically first:** Check `docs/playbook.md`, `rules/`, and relevant `skills/*/SKILL.md` files. Before proposing any new rule, template, or skill, search primary/empirical sources (benchmarks, papers, real production engineering writeups)—never recommend generic templates or unverified assumptions.
2. **Filter through the core criteria:**
   - **Solo two-model fit:** Does this actually help a solo developer using Frontier (AGY orchestrator) + Fast Executor (OpenCode)? Reject team/PR-heavy ceremony unless a solo equivalent adds clear value.
   - **Inverse Trust Pyramid (`@poteto`):** Classify every proposed rule:
     - *Already in code/tooling?* → **Delete / Reject.**
     - *Mechanically enforceable (types, linter, test, hook, CI)?* → **Push into `skills/ci` or repo tooling, not prose.**
     - *Irreducible human judgment?* → **Keep as 1–2 concise lines max.**
   - **Context load vs. gain:** Every always-loaded line (`global-GEMINI.md`) and skill frontmatter costs attention on every turn. Adding a new skill requires proving it cannot live inside an existing skill or be a CLI tool.
   - **Anti-hype / CLI-first:** Prefer CLIs and deterministic scripts over new MCP servers or multi-agent frameworks.
3. **Deliver an honest, non-sycophantic verdict:**
   - **Adopt** (rare — fills a real gap cleanly)
   - **Adapt** (extract the 10–20% that matters and fold it into an existing skill or `docs/playbook.md`)
   - **Reject** (hype, team-only overhead, duplicates existing checks, or adds context rot)
   - Back the verdict with concrete reasoning tied to the current files.
4. **Apply minimally (only if approved):**
   - Keep skills model-agnostic (model names belong in `rules/global-GEMINI.md`, never hardcoded in skills).
   - Keep every `SKILL.md` short, concrete, and free of contradicting instructions.
   - Use natural 1-word skill names and clear frontmatter triggers (one trigger per distinct branch).
   - Update `docs/playbook.md` when a new principle is adopted, and run `./install.sh` if skill mappings change.

## Hygiene Rules for Editing This Repo

- **Public repo safety:** Never commit secrets, passwords, API keys, tokens, or private credentials. Personal archives stay outside this repo.
- **Language:** Everything in this repository is written in crisp, direct English.
- **No sprawl & coherence check:** When editing any doc, rule, or skill, scan the whole file for outdated or contradicting lines and remove them—never just append.
