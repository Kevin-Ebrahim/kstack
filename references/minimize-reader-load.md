# Following a decision through code

Pick a concrete question about a value or decision. Trace it before and after the proposed change. Consider both the layers a reader must follow and the mutable state they must remember.

- Inline a pass-through if it makes the decision easier to follow. Keep a wrapper that names a domain operation, enforces an invariant or isolates a dependency.
- A broad interface that hides little forces readers to learn both the surface and the implementation. Put each rule where readers can discover it once.
- Narrow the scope of mutable state. Prefer locals when possible and derive values that would otherwise need to stay in sync.

Can a new reader more easily explain where the value came from and what can change it?
