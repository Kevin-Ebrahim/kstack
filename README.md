# kstack

kstack gives Codex skills for planning and review, plus an installer for upstream engineering and design libraries.

## Quick start

Install Git, Python 3, Node.js with `npx`, and the Codex CLI. The script installs kstack, Impeccable, Matt Pocock's plugin, Emil Kowalski's skills and watermarks-remover globally for your user. Add `--dry-run` to preview the commands.

```bash
git clone https://github.com/Kevin-Ebrahim/kstack.git
cd kstack
./scripts/install.sh
```

Keep this checkout in place. Codex reads the skills and global `AGENTS.md` through symlinks.

Open Codex and try `$code-review Review my staged changes`. Use `$skill-index` if you're unsure which skill to pick. [Skill catalog](skills/skill-index/references/catalog.md)

[Setup, upgrades, and included libraries](docs/setup.md) · [Codex config reference](docs/codex-config.toml) · [Third-party notices](third-party-notices.md)
