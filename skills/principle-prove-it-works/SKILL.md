---
name: principle-prove-it-works
description: "Verify a user-visible change, integration, or generated artifact when a passing build or status check could hide a failure."
disable-model-invocation: true
---

# Prove It Works

Identify the outcome the user depends on. Choose the smallest authorized check that would fail if that outcome were missing.

- For a UI fix, repeat the original interaction and inspect the resulting state.
- For an integration, follow a representative event through to its destination. A healthy process can still drop events.
- For generated output, open the artifact or read it with its intended consumer. A fresh timestamp alone says little about content.

Prefer an existing check or direct observation. Write a script when repeated runs or a complex comparison justify it. Report what you observed and any part of the path you could not verify.
