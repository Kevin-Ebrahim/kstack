---
name: principle-minimize-reader-load
description: "Use when reviewing or refactoring code where pass-through layers or hidden mutable state make it hard to trace a value or decision."
disable-model-invocation: true
---

# Minimize Reader Load

Measure the work a reader must do to understand code along two independent axes. **Layers to trace** count how many indirections stand between a question and its answer. **State to hold** covers the hidden or mutable context a reader must remember. A flat file with 50 globals can be as hard to reason about as a six-layer adapter stack.

- **Trace a specific decision.** Consider inlining a pass-through layer if it makes the decision easier to follow. Keep a wrapper that names a domain operation, enforces an invariant, or isolates a dependency, even with one caller.
- **Demand interface compression.** A broad interface that hides little complexity makes readers learn both the surface and the implementation. Prefer boundaries that hide meaningful decisions.
- **Shrink state scope:** prefer pure functions (returns over mutations), locals over fields, fields over module state, and module state over globals. Derive instead of sync.
- **Name the invariant at the boundary,** not in every consumer, so the reader learns it once.
- Before adding a layer or a piece of state, ask: does it reduce reader load elsewhere by at least as much?

Compare the trace before and after the proposed change. Can a new reader more easily explain where a value comes from and what can change it?
