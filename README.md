# kstack

kstack gives Codex skills for planning and review, plus an installer for upstream engineering and design libraries.

## Quick start

Install Git, Python 3, Node.js with `npx`, and the Codex CLI. The script installs kstack, [three Matt Pocock skills](docs/setup.md#matt-pocock), Emil Kowalski's skills and watermarks-remover globally for your user. Add `--dry-run` to preview the commands.

```bash
git clone https://github.com/Kevin-Ebrahim/kstack.git
cd kstack
./scripts/install.sh
```

Keep this checkout in place. The installer links `~/.codex/AGENTS.md` to [the tracked global instructions](templates/AGENTS.md), so edits through either path show up in Git.

Open Codex and try `$code-review Review my staged changes`.

Run [`./scripts/doctor.sh`](docs/setup.md#check-the-installation) to check your installation.

[Setup, upgrades, and included libraries](docs/setup.md) · [Example Codex settings](docs/codex-config.toml) · [Third-party notices](third-party-notices.md)
