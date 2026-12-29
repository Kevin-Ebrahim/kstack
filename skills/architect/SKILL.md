---
name: architect
description: "Design data models, interfaces, and module boundaries before substantial changes. Implement only when requested."
disable-model-invocation: true
---

# Architect

Shape the design around the caller's needs before filling in implementation. Scale the exercise to the decision.

## Ground

Read the affected code, requirements, repository instructions, tests, and existing public contracts. Use [how](../how/SKILL.md) for unfamiliar runtime behavior and [why](../why/SKILL.md) when historical constraints matter. Reuse established context rather than rerunning an investigation.

## Sketch

Sketch realistic caller usage first, then derive types, signatures, and module boundaries. Use pseudocode until production edits are requested. Compare alternatives when a material choice is open.

- Choose data structures for common reads and writes. If flags must stay in sync or identifiers are easy to mix up, use [type system discipline](shared/type-system-discipline.md) to rule out invalid combinations.
- When designing a TypeScript API, use [TypeScript contracts](shared/typescript.md) to express constraints without forcing callers to cast or repeat schema definitions.
- When data enters from another system or storage, use [boundary discipline](shared/boundary-discipline.md) to decide where validation belongs and what callers can trust.
- When a proposed layer hides state or adds indirection, [trace one decision](shared/minimize-reader-load.md) to see whether the layer makes ownership easier to find.
- Give each invariant one owner. If multiple actors can write the same state, use [shared state](references/shared-state.md) to decide whether to separate their writes or coordinate them.
- For retryable operations, walk through a second run and a restart after each side effect. Compare durable state with the goal, apply only missing changes, and show how to distinguish abandoned work from a live operation.

Check candidates against [design red flags](references/design-red-flags.md). Prefer a small interface that hides meaningful complexity. Record tradeoffs using the [rationale template](references/rationale-template.md), scaled to the task.

Work in the current agent by default. Optional independent perspectives may help a broad design when delegation is available and authorized; no model family or external arena is required.

## Deliver or implement

A design-only request ends with the proposed shape, alternatives, risks, and next implementation step. If the request includes implementation, proceed within its authorized scope unless the user requested a design checkpoint or a material product decision remains unresolved.

Implement in verifiable increments. Build shared types or test infrastructure first when later steps depend on them. Repeated workarounds, contradictory ownership, or unsafe type escapes are evidence that the sketch needs revision. Revisit the relevant assumption, preserve useful work and unrelated edits, and propose a scoped redesign.

Report the chosen design, why it fits, what changed if implemented, and the evidence and remaining limits.
