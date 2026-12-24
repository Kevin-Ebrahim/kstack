---
name: principle-explain-the-number
description: "Assess whether an evaluation score or quality metric supports a decision. Use benchmark-checklist for speed, latency, and throughput comparisons."
disable-model-invocation: true
---

# Explain the Number

For performance measurements, use [benchmark-checklist](../benchmark-checklist/SKILL.md).

For an evaluation, state which decision the score informs and what difference would matter. Check how the score was computed before interpreting it.

- Identify the cases included in the denominator. Account for skipped trials, timeouts, retries, and failures.
- Inspect representative successes and failures to check that the scoring rule rewards the intended behavior.
- Compare like cases under the same conditions. Check whether the gap holds across repeated trials and relevant subgroups.

Report the sample size, baseline, observed difference, and uncertainty. If the evidence cannot distinguish the claimed improvement from noise or a change in the sample, say so.
