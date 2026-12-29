# Verifying the outcome

Suppose the check passes and the original problem still happens. Where could the two paths diverge? Observe the result beyond that point.

- **UI.** Repeat the interaction from the affected state. A click can succeed while focus, pixels or the next action are wrong. For a transient failure, capture the handoff as well as the final frame. For layout fixes, compare matched renders at the affected scale.
- **Integration.** Follow one identifiable event to its destination. A healthy process or accepted request can still lose, duplicate or misroute it.
- **Generated output.** Open the artifact with its intended consumer and inspect the content that matters. A new timestamp can hide stale data.
- **Persistence.** Read the result back from a fresh session when the current one could be showing cached state.

If the check itself is in doubt, try it on the original failure or a deliberately broken fixture. When a substitute is necessary, say where the observation stops and what it leaves uncertain.
