---
name: tdd
description: Implement features or bug fixes using strict Red-Green-Refactor test-driven development. Use when asked to build or fix something with TDD or test-first.
---

# Test-Driven Development (Red-Green-Refactor)

Use tests as an objective specification so generated code is proven to work at every step.

## Rules

- **Test behavior, not implementation:** Assert on public interfaces, outputs, and observable side effects—never internal private helpers or brittle mocks.
- **One vertical slice at a time:** Do not write a giant batch of tests up front; iterate in small Red-Green cycles.
- **Never skip Red:** Confirm each new test fails for the *right reason* before writing implementation code.

## Loop

1. **Red:** Write the smallest failing test describing one concrete behavior or edge case. Run the targeted test command and confirm it fails as expected.
2. **Green:** Write the minimum clean code required to make that test (and existing tests) pass. Run the test command and confirm green.
3. **Refactor:** With tests green, simplify duplication, sharpen types/names, and clean up structure without changing behavior. Re-run tests to confirm still green.
4. **Repeat** for the next behavior or edge case until the requirement is complete.

## Final Verification

Run the project's full relevant check (targeted test suite + typecheck + lint) and report exact command results.
