---
name: simplify
description: "Simplify a diff or planned change when it introduces duplication, redundant checks, speculative abstractions, or low-value tests."
---

# Simplify

Start with what the change replaces. Aim for less code overall while preserving behavior. Stay within the requested scope.

- **Duplication.** Reuse existing logic, keep each decision in one place, and update callers before removing obsolete paths.
- **Validation.** Drop a guard only if every caller already enforces the condition or the downstream failure is acceptable and occurs before any harmful side effect.
- **Abstractions.** Drop flexibility that no caller or contract needs. Inline a one-use helper when reading the expression is easier than following the call. Keep helpers that name a domain rule or hide meaningful complexity.
- **Tests.** Ask what regression each test catches. Cut duplicate coverage and assertions that only mirror the implementation. Preserve distinct failure paths.

For a review, point to what can go and explain why. When editing, verify the affected behavior. If nothing is worth simplifying, say so and stop.
