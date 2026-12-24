# Setup

## Install kstack

Run `./scripts/install.sh --dry-run` from the kstack checkout to preview the install. Run `./scripts/install.sh` to apply it.

The installer links skills into `~/.agents/skills`. Edit global instructions in `~/.codex/AGENTS.md` (or `$CODEX_HOME/AGENTS.md`).

The installer seeds a missing global file from [the default instructions](../templates/AGENTS.md) and preserves later edits. A regular `AGENTS.md` in the checkout is reserved for project-specific rules. The installer stops before writing links if it finds a conflicting skill or an unexpected instructions link.

Invoke a skill by name, for example `$sharpen`. Skills with `policy.allow_implicit_invocation: false` in `agents/openai.yaml` require an explicit request in Codex. The `disable-model-invocation` field in `SKILL.md` applies to Claude Code.

You can also ask Codex to read a skill's `SKILL.md` directly from the checkout.

### Show skill descriptions in Codex

The installer leaves skill discovery settings unchanged. To help Codex choose skills by their descriptions, set `omit_skill_descriptions = false` under `[features]` in `~/.codex/config.toml` and restart Codex.

If descriptions are cut short, adjust `max_context_tokens` under `[skills]`. The [example settings](codex-config.toml) use 7,000 tokens for the initial skill list. Merge the settings you want into your existing configuration. Leave plugin registrations, hooks, and machine-specific settings in place. Check the result with `codex debug prompt-input` and keep the output private because it includes your session instructions.

## Check the installation

Run `./scripts/doctor.sh` with Python 3.11 or newer and PyYAML. It checks prerequisites, global instructions, kstack links and invocation policies, duplicate local skill names, Markdown references, Codex settings, and the bundled plugin registration. It lists enabled MCP servers and checks local commands without starting servers or testing authentication.

Run `./tests/install.sh` to exercise installation, upgrades, conflict handling, and removal in a temporary home. The tests use stand-ins for external installers and leave your setup alone.

## Upgrade an existing install

If your global `AGENTS.md` still links into this checkout, save any local edits outside the checkout before updating. The installer replaces that legacy link with a regular global file. Restore saved edits there. If the checkout links back to the global file, the installer removes the checkout link so Codex reads the instructions only once.

Update the kstack checkout your symlinks point to. From that checkout, preview the links the upgrade will add and remove.

```bash
./scripts/install.sh --upgrade --dry-run
```

After checking the list, run the upgrade.

```bash
./scripts/install.sh --upgrade
```

The upgrade links new skills and removes retired skill symlinks that belong to this checkout.

## Included libraries

Every install and upgrade installs the bundled Matt Pocock selection and Emil Kowalski's skills globally. Open a new Codex session after installation.

Use the commands below to install each library on its own.

## Matt Pocock

```bash
codex plugin marketplace add "$PWD/marketplace"
codex plugin add mattpocock-skills@kstack
```

Run these commands from the kstack checkout. The [bundled plugin](../marketplace/mattpocock-skills) updates with kstack and contains three skills you invoke by name.

- `$mattpocock-skills:improve-codebase-architecture` reviews a codebase and proposes architectural improvements.
- `$mattpocock-skills:wait-what` explains the previous answer in simpler terms.
- `$mattpocock-skills:setup-matt-pocock-skills` configures issue tracking and domain docs for a project.

If you previously installed the full plugin through kstack, remove it once to avoid duplicate skill names.

```bash
codex plugin remove mattpocock-skills@mattpocock
codex plugin marketplace remove mattpocock
```

## Emil Kowalski

To install Emil's skills globally without running the kstack installer, use the Skills CLI.

```bash
npx skills@latest add emilkowalski/skills --global --agent codex --skill '*' --yes
```

Use `$ask-emil` to choose a workflow and `$prototype` for Emil's UI variants. [Emil's skill guide](https://aiforui.dev/skills)

## Watermarks remover

The kstack installer also clones [watermarks-remover](https://github.com/guillaumemeyer/watermarks-remover) into `~/Repos/watermarks-remover` and installs its two Codex skills. Repeated runs reuse the checkout and preserve existing skills. To update them, use the upstream installer.

`$clean-user-facing-text` handles text without a service. To use `$remove-ai-marks` for supported files, start its local service and keep the terminal open:

```bash
cd ~/Repos/watermarks-remover
make serve
```

Plain-text cleaning through the service also requires configured rewrite models; see the upstream documentation for their setup.

The service defaults to `http://127.0.0.1:8765`. See the [upstream Codex instructions](https://github.com/guillaumemeyer/watermarks-remover#codex-terminal-and-desktop) for configuration and supported formats. Restart Codex to discover newly installed skills.

## Uninstall skills

Run `./scripts/uninstall.sh --dry-run` to see which kstack links the script will remove. Run `./scripts/uninstall.sh` to remove them. Pass the skills directory if you installed to a custom path.

To remove the bundled plugin, run `codex plugin remove mattpocock-skills@kstack` followed by `codex plugin marketplace remove kstack`.

Your global instructions stay in place. If an older install left an `AGENTS.md.kstack-backup`, compare it with your current instructions before restoring it. Use each upstream library's own tools to manage its installation.

## Set up optional MCP servers

Install Codex and Node.js 22.13 or newer with `npx`.

Run `./scripts/setup-mcp.sh` in a terminal. The script starts the Context7 login, registers Chrome Live using `~/.config/chromium`, and asks whether to register Playwright. It reuses existing Chrome Live and Playwright registrations.

Restart Codex and run `/mcp` to check the registrations. Playwright browsers may need extra setup.

Preview the removal commands with `./scripts/remove-mcp.sh --dry-run`. Run `./scripts/remove-mcp.sh` to remove all three registrations. To remove one registration, pass `context7`, `chrome-live`, or `playwright`. Restart Codex after removal.
