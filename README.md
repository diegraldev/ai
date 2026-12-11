# ai

Personal, minimal, high-leverage AI engineering setup for a **solo two-model orchestration workflow**:

- **AGY (Frontier / Orchestrator):** explores without bias, designs architecture, reviews diffs, and orchestrates.
- **OpenCode (Fast Executor):** implements, debugs, runs TDD loops, and operates local CLI tools.

Single source of truth for skills, global orchestration rules, and engineering research. Zero bloat, zero duplicated skills, CLI-first.

## Repository Layout

```text
ai/
├── README.md                  # System map and setup
├── AGENTS.md                  # Repo-only protocol: audit new articles/tools against this setup
├── GEMINI.md -> AGENTS.md     # Symlink so AGY & OpenCode share the same repo-local protocol
├── install.sh                 # Idempotent symlink installer (AGY vs OpenCode separation)
├── rules/
│   ├── global-GEMINI.md       # Machine-global orchestrator rules (~/.gemini/config/GEMINI.md)
│   └── global-AGENTS.md       # Machine-global executor rules (~/.config/opencode/AGENTS.md)
├── docs/
│   └── playbook.md            # Core engineering research & workflow principles
└── skills/                    # Single source of truth for all active skills
    ├── ci/                    # Solo CI/CD (<2 min), pre-push hooks, linters, Harness Engineering
    ├── debug/                 # Reproducible feedback-loop debugging + empirical proof
    ├── review/                # Pre-push / pre-release local diff audit (replaces solo PRs)
    ├── tdd/                   # Strict Red-Green-Refactor for implementation
    ├── landing/               # High-craft, anti-slop product landing pages (motion, 3D, layout)
    ├── deploy/                # Vercel deploy + *.gotors.dev subdomains
    ├── report/                # 60-second self-contained HTML reports (standalone + T3 artifact)
    ├── ardia/                 # Ardia browser CLI automation
    └── screenfast/            # Headless ScreenFast video editing CLI
```

## Skill Allocation (Selective Symlinks)

`install.sh` symlinks only the skills each harness actually needs, keeping context windows clean:

| Skill | Natural trigger | AGY (Orchestrator) | OpenCode (Executor) |
| :--- | :--- | :---: | :---: |
| `ci` | "audit CI", "add hooks/CI", "fix slow CI" | Yes | Yes |
| `debug` | "debug this", "diagnose this bug/regression" | Yes | Yes |
| `review` | "review before push/release" | **Yes** | No |
| `tdd` | "implement with TDD" | No | **Yes** |
| `landing` | "build/redesign a landing page" | Yes | Yes |
| `deploy` | "deploy to foo.gotors.dev" | Yes | Yes |
| `report` | "make a report of these benchmarks" | Yes | Yes |
| `ardia` | "open/read this in Ardia" | No | **Yes** |
| `screenfast` | "edit/export this video with screenfast" | No | **Yes** |

- **AGY** sees **6 skills** (`~/.gemini/config/skills/`).
- **OpenCode** sees **8 skills** (`~/.config/opencode/skills/`).
- Archived personal skills stay local in `~/.config/opencode/skills-archive/` outside this public repo.

## Install / Sync

```bash
git clone https://github.com/diegraldev/ai.git ~/ai
cd ~/ai && ./install.sh
```

## Evolving This Setup

When you find a promising new article, post, paper, or tool:
1. Open an agent inside `~/ai`.
2. Paste the link or content.
3. `AGENTS.md` automatically puts the agent into **Setup Auditor Mode**: it evaluates the idea against `docs/playbook.md`, applies the Inverse Trust Pyramid filter, and outputs a strict **Adopt / Adapt / Reject** verdict before changing anything.
