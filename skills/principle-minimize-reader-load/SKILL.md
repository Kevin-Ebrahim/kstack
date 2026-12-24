---
name: principle-minimize-reader-load
description: "Use when reviewing or refactoring code where pass-through layers or hidden mutable state make it hard to trace a value or decision."
disable-model-invocation: true
---

# Minimize Reader Load

Maintainability is the work a reader must do to understand code. Track two axes: **layers to trace** (indirections between the question and the answer) and **state to hold** (hidden or mutable context the reader must keep in their head). LOC, cyclomatic complexity, and "clean architecture" are proxies. Reader load is the thing that matters. The two axes are independent. A flat file with 50 globals can be as hard to reason about as a 6-layer adapter stack. Guard both. This is the human analog of [Guard the Context Window](../principle-guard-the-context-window/SKILL.md). Working memory is finite for readers too.

- **Trace a specific decision.** Consider inlining a pass-through layer if it makes the decision easier to follow. Keep a wrapper that names a domain operation, enforces an invariant, or isolates a dependency, even with one caller.
- **Demand interface compression.** A broad interface that hides little complexity makes readers learn both the surface and the implementation. Prefer boundaries that hide meaningful decisions.
- **Shrink state scope:** prefer pure functions (returns over mutations), locals over fields, fields over module state, and module state over globals. Derive instead of sync.
- **Name the invariant at the boundary,** not in every consumer, so the reader learns it once.
- Before adding a layer or a piece of state, ask: does it reduce reader load elsewhere by at least as much?

Compare the trace before and after the proposed change. Can a new reader more easily explain where a value comes from and what can change it?
