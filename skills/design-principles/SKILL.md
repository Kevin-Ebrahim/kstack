---
name: design-principles
description: Decide between competing product or engineering choices using project principles, or turn recurring tradeoffs into design guidance.
---

# Design principles

A principle earns its place when it changes which option you would choose.

## Make a decision

Identify who lives with the choice and the outcome they need. Check the user's direction, the project's goals and design notes, and relevant prior decisions. Separate constraints that rule out an option from preferences that help rank the remaining ones.

Use only the defaults that bear on this choice. Project commitments take precedence over these defaults.

- **Protect the everyday path.** Try the common task and its recovery path. Prefer a good default over a new setting unless people really need different outcomes. Keep required controls reachable.
- **Give each invariant one owner.** Validate external data where it enters. Model valid states so callers can rely on the guarantee. Recheck it where another writer can invalidate it.
- **Make the next change easy to follow.** Trace one concrete change through the design. Keep a boundary that hides a decision or protects an invariant. Collapse indirection that just makes readers chase a value. Count hidden state as well as layers.
- **Preserve observable promises.** Identify what a user or caller can rely on. A useful check catches a broken promise and survives an internal reorganization.
- **Reconsider the shape when constraints change.** If each new case needs another workaround, sketch what you would build knowing today's requirements. Weigh migration and compatibility costs before choosing the smallest coherent change.

Compare the strongest alternatives against the same criteria. When principles conflict, explain which outcome takes priority and why. Recommend a choice, the cost you accept, and what would reverse it. Test disputed facts when possible. Ask about an unresolved preference only if it would change the choice.

## Capture a principle

Look for explicit direction or recurring tradeoffs in decisions and corrections. Treat inferred preferences as proposals. Try each on a different decision and find a case where the opposite choice should win.

For example, a decision to protect a modified config file might suggest “Preserve user edits even if an upgrade has to pause.” That would also protect a hand-edited theme. A disposable cache can be rebuilt freely.

If the principle predicts a choice the user rejects, narrow its scope or revisit the priority. When asked to save guidance, use the project's design notes. Keep the reason and exception with the rule. Leave one-off decisions in their original context.
