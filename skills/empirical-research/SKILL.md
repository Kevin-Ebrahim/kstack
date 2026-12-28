---
name: empirical-research
description: Test whether a proposed change or claim holds up against a baseline. Use when a measurement, reproduction or comparison could change a product or engineering decision.
---

# Empirical research

Start with the decision the evidence needs to settle. Keep the investigation proportional to the cost of getting it wrong.

## Decide what would change your mind

Find the relevant project goal and the constraints or design principles that shape the choice. Use the request if there is no written goal. Identify the assumption most likely to change the decision if wrong. Predict an observable difference between the proposal and the current approach, and a result that would count against it.

Choose the criteria before seeing the results. If a threshold is missing, report the tradeoff or mark a proposed threshold as provisional. A measurement can reveal a cost. The user or project decides whether that cost is acceptable.

## Run the smallest useful comparison

Establish what happens today on a representative case. Check whether an existing workflow already solves the problem. For a new capability, compare against the current workaround or the simplest viable alternative.

Reuse credible evidence when it covers the same conditions. Otherwise run a focused check, replay, or isolated prototype within the authorized scope. Keep experiments separate from live changes. For repeated comparisons, use a small script if it makes the result easier to reproduce.

- Match the evidence to the claim. A log can show how often people retry. To learn why, observe the interaction or ask them. State the limits of any proxy.
- Keep inputs and conditions comparable. Check that each alternative actually did the work and inspect the result where the user depends on it.
- Try a case that could expose a misleading win. For example, a faster search might silently omit matches. Compare returned records as well as elapsed time.
- For noisy measurements, repeat and vary run order. For scores, account for skipped cases, retries, failures and changes in the sample. Inspect individual disagreements. Use the [benchmark checklist](../benchmark-checklist/SKILL.md) for performance claims.
- When a result is surprising, test the strongest competing explanation. Stop when further checks are unlikely to change the choice or require unavailable access.

## Make the call

Lead with the decision the evidence supports and how it serves the goal. Separate what you observed from your explanation. Give enough detail to repeat the decisive check, including the baseline, the result and any limitation that could reverse the conclusion.

If the evidence is mixed, explain where each option wins. If the check cannot be run or cannot distinguish the alternatives, say what remains unknown and give the smallest next test. Never present a planned experiment as a result.
