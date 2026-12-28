---
name: project-goals
description: Define, refine or assess what success means for a project and its subsystems. Use to settle scope, priorities or acceptance criteria when a proposed feature or metric leaves the outcome unclear.
---

# Project goals

What should someone be able to do when this succeeds, and how would we know?

## Recover the intent

Start with the user's stated aim and the closest maintained sources, such as a product brief, roadmap or subsystem contract. Check a real workflow when one exists. Use current behavior as a baseline. Treat it as a requirement only when someone relies on it or the project promises it.

Distinguish agreed outcomes and constraints from your proposals. If sources conflict, surface the difference that affects this decision. With little context, draft a plausible goal from the request and ask only about choices that would materially change it.

## Make success observable

- Identify the person or caller, the situation and the result they need. For a proposed feature, consider what problem would remain if it shipped tomorrow. Preserve any explicitly required deliverable.
- Connect each relevant subsystem to that result. Describe what the next consumer needs from it and how a failure would show up there. Stop when further detail would change no decision.
- Choose a check someone else could repeat. Give the conditions and observable pass or failure. For a metric, specify what counts, the population, and the comparison. Keep measured baselines, agreed targets and proposed thresholds distinct. A concrete scenario can be enough.
- Look for a way to improve the measure while making the outcome worse. Protect the behavior at risk. State priorities and exclusions only where they help decide scope.

For example, a shorter setup can still lose someone's work. A useful upgrade goal is that an existing user can adopt new defaults while retaining personal edits. The installer should flag a conflicting file before changing anything. Try both a modified file and an untouched one so refusing every upgrade cannot pass.

## Use the goal

For a proposal, say which outcome it advances, what it puts at risk and how to judge it. When a subsystem wins at the expense of the overall goal, make that conflict visible. For a status check, distinguish observed results from untested expectations. For a new goal, show how it would decide a real scope question.

Keep goals with the project. When asked to save them, update the document that already owns the goal or use a short section in the nearest project document. When a target changes, explain why and distinguish a revised goal from progress against the old one.
