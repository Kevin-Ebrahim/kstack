---
name: chrome-live-repro
description: Use chrome-live to find and reproduce browser UI bugs that depend on action order, focus, navigation history, async timing, or state in the user's existing tab. Especially useful when a fresh browser passes or the controls report success while the screen looks wrong.
---

# Reproduce a state-dependent browser bug

**Start in the affected tab.** Call `mcp__chrome_live__list_pages`. Match the reported app and route, then use the returned `pageId` for subsequent calls. The selected tab or its position in the tab strip can be misleading. If multiple tabs match, use a distinguishing detail from the report. Capture the current screen or relevant UI state before reloading, navigating, or editing code. A reload can erase the only reproduction.

**Find the first wrong transition.** Replay the user's gestures in order, including where focus started and what happened between actions. If the sequence is unknown, vary one detail where the behavior could diverge. For example, a second click at the same pointer position can miss a button that moves during an animation. An automated click that locates the button afresh each time can hide that bug.

**Check the visible result.** Compare the expected screen with what appeared at the failing step. Use a cropped screenshot or a short screencast for rendering and timing bugs. Use a DOM snapshot, focused element, or relevant request status to explain the observation. Keep captures scoped to the affected control and use dummy input for sensitive fields. Reproduce consequential submissions with a fixture or test account when a live submission is outside the task.

**Replay after a fix.** When a fix is requested, repeat the shortest failing sequence from the same starting state. If Chrome reports success but the screen or saved state disagrees, [trace the outcome](shared/prove-it-works.md) beyond the successful action. Carry the user-visible failure into a regression test when existing checks would miss it. Report the sequence, the first observed difference, and where the fix was verified.

**If the connection fails**, tell the user to open `chrome://inspect/#remote-debugging` in the Chromium window with the affected tab, enable **Allow remote debugging for this browser instance**, and approve the connection if prompted. They can close the settings tab and leave the checkbox on while debugging. Retry `mcp__chrome_live__list_pages` once they confirm. If it still fails, give the exact error and check whether this Codex session has the `chrome-live` MCP server configured. If you continue with a recording or an isolated browser, identify the source of that evidence.
