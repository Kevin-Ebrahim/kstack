---
name: principle-subtract-before-you-add
description: "Use when a requested change would duplicate existing logic or build on an obsolete path. Look for a scoped removal that simplifies the change."
disable-model-invocation: true
---

# Subtract Before You Add

Identify what the new code would replace. Check callers and failure paths before removing existing behavior. For a redundant guard, verify where its invariant is enforced and whether it still holds here.

Remove confirmed duplication first when the result is independently verifiable. Otherwise replace the old path and its callers together. Leave unrelated cleanup alone.
