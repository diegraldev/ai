---
name: debug
description: Diagnose hard bugs, flaky failures, or performance regressions using a reproducible feedback loop and empirical evidence. Use when asked to debug, diagnose, trace, or fix something broken, failing, or slow.
---

# Empirical Debug Loop

Never guess fixes or edit code blindly. Build a tight pass/fail signal first, prove the root cause with evidence, then fix it permanently.

## Rules

- **Redact secrets** from any command output or logs shown (`<REDACTED>`).
- **No speculative edits:** Do not patch code until you can reproduce the failure deterministically.
- **Prove empirically:** Measure before and after (exit code, latency, memory, output diff).

## Steps

1. **Build a tight feedback loop (highest priority):**
   Construct the fastest automated reproducer that goes red on *this* bug, in rough order of preference:
   - Failing unit/integration test at the closest seam
   - Minimal CLI or `curl` script asserting on stdout/status
   - Replayed trace/payload saved to disk
   - Throwaway harness invoking the target function directly
   - `git bisect run` if the regression appeared between two known commits
   - Property/fuzz loop (e.g. 500–1000 inputs) for intermittent bugs
2. **Isolate the root cause:**
   - Form a falsifiable hypothesis, add targeted instrumentation or run a controlled experiment, and verify against actual output.
   - Discard any hypothesis contradicted by data immediately.
   - Distinguish symptoms from root causes (do not silence errors with retries, broad `try/catch`, or type casts).
3. **Fix cleanly at the root:**
   - Apply the smallest change that eliminates the root cause without breaking existing contracts.
4. **Lock it in (Harness Engineering):**
   - Convert the reproducer into a permanent regression test (unless truly throwaway infra) and run the relevant test suite + typecheck/lint.
5. **Report concisely:**
   - Root cause (1–2 sentences)
   - Reproducer used
   - Fix applied + before/after empirical proof.
