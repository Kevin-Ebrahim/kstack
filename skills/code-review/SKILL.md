---
name: code-review
description: "Review a diff against requirements and repository standards. Trace downstream effects and verify potential regressions with independent agents."
---

# Code review

Review the requested diff using independent agents for requirements and repository standards, then validate and prioritize their actionable findings.

## Establish scope

Honor the supplied commit, branch, PR, or working-tree scope. Resolve the base before reviewing. For a branch comparison, use the merge base when appropriate; for a literal commit-to-commit request, use those endpoints. Include staged and unstaged changes when reviewing work in progress. State the comparison and distinguish an empty diff from a completed substantive review.

Find requirements in the user's request, relevant issues, specs, commits, and project documents. Use available repository or tracker tools; no setup skill is required. Ask only when missing intent makes a meaningful judgment impossible. Otherwise report the coverage limit and continue.

Read applicable repository instructions and standards. Repository conventions override generic preferences.

## Review

When delegation is available and permitted, launch two independent review agents in parallel: one checks the diff against the user's requirements and relevant specs; the other checks it against repository instructions and standards. Request `gpt-6.2-sol` with `xhigh` reasoning for both where supported. Give each the exact comparison, relevant context and instructions to return evidence-backed findings with file locations and concrete consequences. Keep the review read-only and do not share one agent's findings with the other before their independent reviews.

If the requested model or reasoning level is unavailable, use the available agent configuration and disclose the substitution. If delegation is unavailable or prohibited, review both perspectives directly and disclose that the review was performed without subagents. Never claim independent review that did not happen.

Trace changed behavior through callers, data boundaries, error paths, state transitions, and tests. Look beyond symbol references for consumers of stored records and serialized messages, including other processes. Check how configuration and startup order affect compatibility. Look for missing requirements and unintended scope changes.

Identify the assumptions that would cause the most harm if wrong. Check them against the actual implementation and pinned versions. Use the smallest authorized test or reproduction that could disprove each one.

Use these checks when relevant. Report a finding only when you can show a concrete consequence.

- If a guard changes, use [boundary discipline](shared/boundary-discipline.md) to trace where the input becomes trustworthy and what could invalidate it.
- If a model gains variants or interchangeable IDs, use [type system discipline](shared/type-system-discipline.md) to find invalid states or missed cases the compiler still accepts.
- If a TypeScript change adds a cast, guard or duplicate schema, check [TypeScript contracts](shared/typescript.md) for guarantees the implementation fails to establish.
- If a test seems brittle or misses a regression, check [observable behavior](shared/test-behavior.md) to identify which promise the test should protect.
- If a layer or shared state obscures ownership, [trace a decision](shared/minimize-reader-load.md) to pinpoint the extra dependencies callers must track.
- If a quality score justifies a change, check [how it was measured](shared/explain-the-number.md) for missing cases or a misleading comparison.
- If a change duplicates logic or adds speculative abstractions, use [simplify](../simplify/SKILL.md) to identify what can go.

The coordinating agent checks the code and evidence behind the agents' findings, resolves disagreements, and removes unsupported or duplicate claims. Separate introduced defects from pre-existing issues. Avoid duplicating findings already enforced by tooling unless the change bypasses or breaks that enforcement.

## Report

Lead with findings ordered by severity and user impact. Each finding names the location, triggering condition, consequence, requirement or standard affected, and supporting evidence. Merge duplicates across the standards and requirements perspectives.

If no actionable findings survive, say so. Describe material coverage gaps separately from risks you ruled out. For each unverified assumption that matters, name the check that would settle it. Do not implement fixes or post the review externally unless requested.
