---
name: optical-alignment
description: Strict visual review of rendered UI spacing, optical alignment, glyph placement and visual weight. Use for spacing audits, component ratings, or reassessing alignment across states and display scales. Read-only by default.
---

# Optical alignment review

Assess every component in scope against a strict visual standard. Examine the
actual rendered pixels of each element, including the glyphs inside buttons.
Container dimensions and mathematical centering alone cannot establish
visual balance.

Review independently, including components previously awarded 10/10.
Form your verdict before comparing it with earlier findings. Require
evidence for every deduction. Report findings without changing the
implementation unless the user explicitly requests fixes.

## Review standards

1. **Optical centering.** Check the placement of each control within its
   group and the visible content within each control separately. Inspect
   both axes. A centered button can contain an off-center glyph.
2. **Visual weight.** Account for stroke width, filled area, contrast and
   asymmetry. Preserve deliberate optical offsets when they improve balance.
   A geometric midpoint or pixel centroid alone cannot establish a defect.
3. **Negative space.** Compare the gaps between visible edges, the padding
   inside controls and the outer insets of each group. Check whether the
   spacing makes related elements read together. Equal gaps can look uneven
   when adjacent elements differ in weight.
4. **Typography.** Inspect visible letterforms, digits and punctuation
   against their neighbors. Check baselines, icon-to-text alignment and
   spacing as values change width. A centered line box can hide a low label.
5. **Interaction states.** Compare rest, hover, press, keyboard focus and
   selected states where applicable. Check highlights and focus rings
   against the controls they identify. Assess hit areas separately.
6. **Continuity.** Compare variants, content changes and intermediate
   transition frames. Identify what should remain anchored. Flag unintended
   drift, collisions and changes in perceived spacing at normal speed.
7. **Display scaling.** Verify at 100% and 125% using independent native
   renders with matching content. Check whether an issue persists or only
   appears at one scale. Resizing a screenshot cannot verify another scale.

## Evidence requirements

- Inventory the components and relevant states first. Inspect each at actual
  size in context, then magnify the original capture to diagnose discrepancies.
- For a symmetric glyph, measure opposing gaps to the painted boundary.
  An 8 px top gap and a 10 px bottom gap put the glyph 1 px high.
  Exclude shadows. If antialiasing changes the measured edge, report a range.
- Label physical pixels and logical units. Establish the capture scale before
  converting. Never prescribe a global offset from one rasterized sample.
- Support perceptual findings with a specific visual comparison. Explain
  what looks uneven at actual size and why it matters. A difference visible
  only under magnification needs further evidence before it costs points.
- If only screenshots are available, assess what they show. Identify missing
  states, scales or measurements. Mark unseen components unverified.
  Code inspection can suggest a cause but cannot verify appearance.

## Verdict

Lead with the most consequential finding. For a full assessment, report
each component once, including those that passed. For a narrow question,
answer it directly. State which scales and states you inspected.

| Component and state | Score /10 | Rendered evidence | Recommended change |
| --- | --- | --- | --- |

Use these anchors when scoring. Follow the user's requested format.

- **10** means no visible improvement is warranted in the inspected states.
- **9** means a subtle, reproducible imbalance is visible at actual size.
- **7–8** means a clear spacing or alignment issue affects visual balance or grouping.
- **6 or below** means the issue disrupts reading, tracking or using the control.

Explain changed scores with fresh evidence. Never deduct points for missing
coverage or award a pass to an unseen state. Report coverage gaps separately.

## Fix the root cause

Trace each visible defect to the first place the rendering goes wrong.
A glyph sitting 1 px high tells you where it landed. It does not tell you
to move it down 1 px. Compare other glyphs in the same control and the same
glyph in other controls to isolate the cause.

Recommend and, when authorized, fix the defect where it originates, even
when that requires changing a shared component. Never compensate at the
call site for incorrect layout, font metrics or scaling. Use a glyph-specific
optical adjustment only when the artwork itself warrants it.

If the cause is uncertain, state what remains unknown and the next check
that would distinguish the likely causes. Keep proposed fixes separate
from confirmed findings.

After a fix, compare matched before and after captures at both scales.
Verify the original failure and check other consumers of any shared change.
If a component preview looks right but the app still looks wrong, use
[outcome verification](shared/prove-it-works.md) to isolate the difference
in the affected state and scale.
