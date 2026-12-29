---
name: audit-transitions
description: Trace web navigation and multi-step flows in a real browser to find single-frame blanks, loading flashes, stale screens, and layout jumps. Use when a transition flickers or a flow needs a state-by-state audit.
---

# Audit UI transitions

## Map what the user can do

Start from the reported journey. Follow its links, form handlers and redirects to list each reachable transition in scope. Record the source, the action and the first usable destination. A URL can contain several states. For example, submitting an email, revealing a password and opening recovery are three distinct states even if the path never changes.

For a whole-flow audit, include entry and exit in both directions, direct visits and reloads, browser Back and Forward, and reachable success, error, retry and cancel paths. Include signed-in and signed-out paths when session state changes the UI. Keep a row for each path until it has a browser result or a specific reason it could not be exercised.

## Watch the handoff

- Drive the local app through its visible controls. Identify each state by what someone can see and use, such as its heading, primary control and hero image. Record any intended entrance animation or pending state so the test can recognize it.
- Start observing before the action. Sample visibility on each animation frame until the destination has rendered and settled. Flag a blank frame, a loading label that disappears, content jumping as an asset arrives, or the old screen returning after the new one appeared. Record the action and the first bad frame. For reloads and full document navigations, capture a browser filmstrip or trace with screenshots across the document boundary.
- Repeat a cold visit and a warm return. Hold a relevant asset, route chunk or API response through a paint, then release it. Check what stays visible while it is pending and what replaces it. Where requests can overlap, go Back or navigate elsewhere before releasing the old response. Exercise narrow screens and reduced motion when they change the handoff.
- Use a local fixture or test account for authenticated branches. Mark simulated responses in the results. On sign-out or access loss, protected content must disappear as soon as access ends.

## Fix and verify

For an audit, report the failing paths and how to reproduce them. When asked to fix them, trace the first bad frame to the state change that caused it. Keep the current usable screen or shared layout in place until the destination is ready, where access permits. On a direct visit, show the destination's stable layout from the first available paint. Preserve useful slow-load and error feedback.

Extend the project's browser suite with the failing path. If the destination assertion passes despite a flash, use [outcome verification](shared/prove-it-works.md) to identify the missing observation during the handoff. Verify the check fails on the original behavior and passes after the fix. If building a new frame check, verify it detects a deliberately injected one-frame blank in a disposable fixture. Rerun the affected paths, including their return journeys, and identify any untested branches.

In Prophab Metering, start with the Page navigation section of `docs/DESIGN.md`. Reuse `expectTransition` in `e2e/transition.ts`, add journeys to `e2e/navigation.e2e.ts`, and run `vp run test:browser`.
