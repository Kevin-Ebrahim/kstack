---
name: redesign
description: "Reconsider an existing design when requirements change, workarounds accumulate or new evidence undermines a design decision. Compare a redesign with a local fix."
disable-model-invocation: true
---

# Redesign from first principles

Identify the assumption that no longer holds. What would you build if you had known the current constraints from the start?

Read affected behavior, types, consumers, and constraints. Compare a coherent redesign with a localized change, accounting for compatibility, migration cost, and the user's scope.

Choose the design that best serves the project's goals. When both solutions work equally well, prefer the more contained change. Propose work beyond the authorized scope separately.

When implementing, make each step verifiable and update affected interfaces, tests, documentation, and examples. Preserve unrelated edits and behavior.
