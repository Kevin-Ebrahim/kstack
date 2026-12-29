---
name: debug
description: "Diagnose a bug by tracing the failure to the first incorrect behavior. When repeated fixes fail, test their shared assumption before trying another."
disable-model-invocation: true
---

# Debug

Trace the observed failure back to the first incorrect decision or missing handling. Reproduce it when practical and distinguish evidence from hypotheses.

If two fixes based on the same assumption fail the same check, write down that assumption before trying a third. Predict what you would observe if it were false and test that prediction directly. If the assumption fails, look for what the failing cases have in common. If it holds, trace the cause one step further upstream. Use [build the lever](../principle-build-the-lever/SKILL.md) when the check is worth repeating.

Ask whether the triggering state is legitimate. If it can occur, handling it where the contract requires is a real fix. If it should be impossible, investigate its producer rather than hiding the consequence.

Use actual errors, state, and targeted instrumentation. For restart-only bugs, inspect persisted configuration, caches, locks, and serialized state. Follow the cause across components. When fixing the bug, correct confirmed violations of the same requirement and preserve intentional differences.

Guards, retries, and compatibility workarounds can be necessary. Preserve them until their protecting condition is removed or proven obsolete. Keep comments that explain non-obvious rationale.

Verify the original failure path and relevant nearby behavior. When a hard-to-find fact would benefit future debugging, propose a proportionate diagnostic signal.
