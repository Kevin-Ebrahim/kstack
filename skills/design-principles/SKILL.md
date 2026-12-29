---
name: design-principles
description: Resolve software design tradeoffs around shared responsibilities, defect scope and compatibility, or capture a recurring design principle.
---

# Design principles

When given an outcome, choose the design within scope. If you disagree with a prescribed approach, explain why before proceeding.

Judge alternatives against the project's goals and constraints. Challenge your preferred design as readily as existing code. Reconsider both when the evidence changes.

- Isolate decisions likely to change. Share an abstraction when it keeps a common rule consistent. Let code that changes for different reasons evolve independently.
- Prefer guarantees enforced by architecture, types or automated checks over rules people have to remember.
- Treat a reported defect as evidence of a potentially broader failure. Establish its extent, correct confirmed violations of the same behavioural requirement, and prevent recurrence structurally where justified. Recheck the original case after broadening the fix.
- Existing behaviour alone doesn't justify compatibility. Weigh project commitments, actual consumers and the consequences of being wrong.

When asked to capture a principle, name the decision it would change.
