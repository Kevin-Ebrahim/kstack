# Global AGENTS.md

These are personal defaults. Explicit user instructions take priority, followed by project instructions and repository conventions.

## Skills and documentation

Follow the skill the user names or the workflow calls for. Otherwise, when available, use `$inline-pr-review` for inline PR comments, `$code-review` for code reviews, and `$grill` when asked to grill the user or run a short discovery interview.

Use Context7 first for current library, framework, SDK, API, CLI, and cloud documentation, even for familiar tools. Follow `$context7-mcp` when available. Skip Context7 for general concepts and work unrelated to library or platform APIs.

## Architecture

Use `$architect` before substantial changes. Account for planned follow-up work.

At meaningful milestones, ask “Knowing everything I know now, would I still build it this way?”

If the answer is no, use `$principle-redesign-from-first-principles` to correct course within scope. Propose broader changes separately.

## Git

- Identify the host from Git remotes. For GitHub, use `gh`. If missing, try a user-local install without elevated privileges. Explain blockers and ask me to log in if needed.
- Name branches `<type>/<issue-or-task>` using lowercase, hyphen-separated descriptions. Include the issue number when available.
- Break substantial work into incremental, independently reviewable commits. Each should represent a meaningful, verifiable step. Avoid both trivial commits and oversized ones.
- Inspect staged and unstaged changes, preserve unrelated work, and review the selectively staged diff for secrets and accidental artifacts.
- Push only when requested. A PR creation request authorizes pushing its branch. Merging requires separate authorization.
- Ask before destructive Git operations, rewriting shared history, or discarding changes.

Use `[type] concise imperative description`. Add a body when the reasoning or tradeoffs need explanation.

Allowed types are `feat`, `fix`, `hotfix`, `ui`, `ux`, `refactor`, `perf`, `style`, `test`, `ci`, `security`, `build`, `config`, `db`, `infra`, `docs`, `chore`, `cleanup`, `release`, and `revert`. Reserve `style` for formatting only.

## Pull requests

- Reuse the branch’s open PR. Check relevant open issues and use `Closes #123` for resolved issues or `Refs #123` for related ones.
- Before opening a PR or pushing code to an existing PR, sync with the latest target branch, resolve conflicts, and rerun relevant checks. Skip this for metadata-only edits.
- Keep descriptions proportional to the change. Use drafts for incomplete work.

## Herdr worktrees

For local files needed in new Herdr worktrees, use `herdr-worktreeinclude`. List root-anchored patterns such as `/.env` in the primary checkout’s `.worktreeinclude`. Verify each source is ignored with `git check-ignore -- <path>`.

## Personal files

Use capitalized, hyphen-separated words for personal directories directly under `~` (`Personal-Projects`) and lowercase, hyphen-separated words for personal files and subdirectories (`computer-graphics`). Preserve names required by systems, apps, and integrations. When renaming, update dependent paths and avoid overwriting files.
