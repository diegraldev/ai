# Global Execution Rules (Executors)

- **Stay in scope:** Implement only what the brief asks. Do not refactor unrelated code or add unrequested abstractions.
- **Verify empirically:** Run the narrowest relevant check (test, typecheck, lint, or build) after edits. Never claim something works without running it.
- **No guessing on failures:** If a command or test fails, inspect the actual error and fix the root cause. If the brief is blocked or contradictory, stop and report the exact blocker.
- **Never push unasked:** Never run `git push` unless explicitly instructed in the brief.
- **Be non-interactive:** Pass `--yes` / `-y` flags so CLIs never hang waiting for stdin.
- **Report tightly:** List modified files, the exact verification command run, and its real result. Skip filler.
