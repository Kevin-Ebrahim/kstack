# Global AGENTS.md

These are personal defaults. Explicit user instructions take priority, followed by project instructions and repository conventions.

## Skills and documentation

Reserve skills for specialized capabilities and reusable workflows. Keep project goals, constraints and measures of success in project documentation.

Follow the skill the user names or the workflow calls for. Otherwise, when available, use `$inline-pr-review` for inline PR comments, `$code-review` for code reviews, and `$grill` when asked to grill the user or run a short discovery interview.

Use Context7 first for current library, framework, SDK, API, CLI, and cloud documentation, even for familiar tools. Follow `$context7-mcp` when available. Skip Context7 for general concepts and work unrelated to library or platform APIs.

## Local tooling

Use the project's documented commands, lockfiles and test instructions first. Prefer these tools when available. If a command is missing, use an equivalent or check the local setup with `dev doctor agents diagnostics` where supported.

- Search text with `rg` and filenames with `fd`. Use `ast-grep` for structural code searches and preview matches before rewriting.
- Inspect JSON with `jq` and YAML with Mike Farah’s `yq`. Check the installed `yq` variant before editing files.
- Discover tasks with `just --list` in projects with a justfile. Use `uv` for Python projects that use it.
- Choose checks that fit the change, such as `ruff check`, `shellcheck`, `shfmt -d`, `actionlint` or `typos`.
- Use `difft` for syntax-aware diffs, `tokei` for language counts and `tree -L 2` for a short directory overview.
- Use `hyperfine` only for commands safe to repeat. Limit diagnostics to the intended processes and services, and keep secrets out of logs.

## Engineering principles

Use `$architect` before substantial changes. Account for planned follow-up work.

- When given an outcome, choose the design within scope. If you disagree with a prescribed approach, explain why before proceeding.
- Judge alternatives against the project's goals and constraints. Challenge your preferred design as readily as existing code. Reconsider both when the evidence changes.
- Isolate decisions likely to change. Share an abstraction when it keeps a common rule consistent. Let code that changes for different reasons evolve independently.
- Enforce requirements through architecture, types or automated checks wherever practical.
- Establish the full extent of a reported defect. Fix confirmed violations of the same behavioral requirement, preserve intentional differences and prevent recurrence structurally where justified. Recheck the original case.
- Base compatibility decisions on project commitments, actual consumers and the consequences of being wrong.
- Verify the intended outcome where the user or caller observes it. Choose and run the smallest check that would catch a failure there. State what remains unverified.

At meaningful milestones, ask “Knowing everything I know now, would I still build it this way?”

If the answer is no, use `$redesign` to correct course within scope. Propose broader changes separately.

When adding a principle, name the decision it would change.

## Git

- Identify the host from Git remotes. For GitHub, use `gh`. If missing, try a user-local install without elevated privileges. Explain blockers and ask me to log in if needed.
- Name branches `<type>/<issue-or-task>` using lowercase, hyphen-separated descriptions. Include the issue number when available.
- Create worktrees under `~/Dev/worktrees/<repo>/<branch>`, replacing `/` in branch names with `-`. Specify the branch at creation time to avoid generated IDs.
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

## Worktree environment files

Treat the primary checkout as the source of truth for shared local environment variables. When introducing a variable in a linked worktree, update the tracked `.env.example` with a safe example and add the variable to the corresponding local file in both checkouts. Preserve existing values and keep temporary or branch-specific overrides in the worktree. Ask me for missing secrets. Never expose secret values or commit local environment files.

For local files needed in new worktrees, use `t3-worktree-include` for T3 Code or `herdr-worktreeinclude` for Herdr. List root-anchored patterns such as `/.env` in the primary checkout’s `.worktreeinclude`. Before writing local values, verify that Git ignores the file in both checkouts with `git check-ignore -- <path>`. Verify that the include rules select the file for new worktrees. T3’s `--dry-run` skips files that already exist in the destination.

## Personal files

Use capitalized, hyphen-separated words for personal directories directly under `~` (`Personal-Projects`) and lowercase, hyphen-separated words for personal files and subdirectories (`computer-graphics`). Preserve names required by systems, apps, and integrations. When renaming, update dependent paths and avoid overwriting files.
