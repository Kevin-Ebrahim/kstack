---
name: simplify
description: "Simplify a diff or planned change when it introduces duplication, redundant checks, speculative abstractions, or low-value tests."
---

# Simplify

Start with what the change replaces. Aim for less code overall while preserving behavior. Stay within the requested scope.

- **Duplication.** Reuse existing logic, keep each decision in one place, and update callers before removing obsolete paths.
- **Validation.** Drop a guard only if every caller already enforces the condition or the downstream failure is acceptable and occurs before any harmful side effect.
- **TypeScript.** If a cast or parallel interface looks redundant, check [TypeScript contracts](shared/typescript.md) for a way to remove it without weakening the guarantee.
- **Abstractions.** Drop flexibility that no caller or contract needs. If inlining would expose hidden state or scatter a rule, [trace a decision](shared/minimize-reader-load.md) to compare what readers must keep in mind.
- **Tests.** Before cutting seemingly redundant coverage, check [observable behavior](shared/test-behavior.md) for distinct failures each test can catch.

For a review, point to what can go and explain why. When editing, verify the affected behavior. If nothing is worth simplifying, say so and stop.
