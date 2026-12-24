#!/usr/bin/env bash
# Exercise the installer in a disposable checkout without contacting external services.
set -euo pipefail
trap 'echo "Installer check failed at line $LINENO" >&2' ERR

repo=$(dirname -- "$(dirname -- "$(realpath -- "${BASH_SOURCE[0]}")")")
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
export HOME="$tmp/home" CODEX_HOME="$tmp/home/.codex" PATH="$tmp/bin:$PATH"
export GIT_ALLOW_PROTOCOL=file
skills=$HOME/.agents/skills
agents=$CODEX_HOME/AGENTS.md
watermarks=$HOME/Repos/watermarks-remover
mkdir -p "$tmp/bin" "$tmp/checkout" "$watermarks/skills"
cp -R "$repo"/{scripts,templates,marketplace,skills,third-party-notices.md} "$tmp/checkout/"
cd "$tmp/checkout"

# Stand in for the upstream installers and reuse a local watermarks checkout.
for tool in npx codex; do
  printf '#!/bin/sh\necho "${0##*/} $*" >> "$HOME/calls"\n' > "$tmp/bin/$tool"
  chmod +x "$tmp/bin/$tool"
done
git init -q "$watermarks"
git -C "$watermarks" remote add origin https://github.com/guillaumemeyer/watermarks-remover.git
for name in clean-user-facing-text remove-ai-marks; do
  mkdir "$watermarks/skills/$name"
  printf '%s\n' '---' "name: $name" '---' > "$watermarks/skills/$name/SKILL.md"
done
cat > "$watermarks/install_skill.py" <<'PY'
from pathlib import Path
import shutil, sys
name = sys.argv[sys.argv.index("--skill") + 1]
shutil.copytree(Path(__file__).parent / "skills" / name, Path.home() / ".agents/skills" / name)
PY

./scripts/install.sh --dry-run >/dev/null
[[ ! -e $skills && ! -e $agents && ! -e $HOME/calls ]]
./scripts/install.sh
[[ -L $agents && $agents -ef templates/AGENTS.md ]]
[[ ! -e AGENTS.md && ! -L AGENTS.md ]]
for path in skills/*/SKILL.md; do
  [[ $HOME/.agents/$path -ef $path ]]
done
grep -Fxq "codex plugin marketplace add $PWD/marketplace" "$HOME/calls"
grep -Fxq 'codex plugin add mattpocock-skills@kstack' "$HOME/calls"
grep -Fq 'add emilkowalski/skills' "$HOME/calls"
[[ -f $skills/remove-ai-marks/SKILL.md && -f $skills/clean-user-facing-text/SKILL.md ]]

cat > "$CODEX_HOME/config.toml" <<EOF
[marketplaces.kstack]
source = "$PWD/marketplace"
[plugins."mattpocock-skills@kstack"]
enabled = true
EOF
./scripts/doctor.sh
cp -R skills/architect "$skills/duplicate"
if ./scripts/doctor.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fq 'architect in ' "$tmp/log"
mv "$skills/duplicate" "$tmp/duplicate"

echo 'tracked edit' >> "$agents"
grep -Fxq 'tracked edit' templates/AGENTS.md
unlink "$agents"
cp templates/AGENTS.md "$agents"
if ./scripts/doctor.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fq 'Global instructions' "$tmp/log"
ln -s "$agents" AGENTS.md
ln -s "$PWD/skills/retired" "$skills/retired"
ln -s "$tmp/other" "$skills/other"
./scripts/install.sh --upgrade --dry-run >/dev/null
[[ ! -L $agents && -L AGENTS.md && -L $skills/retired ]]
./scripts/install.sh --upgrade >/dev/null
[[ ! -L AGENTS.md && ! -L $skills/retired && -L $skills/other ]]
./scripts/install.sh
[[ -L $agents && $agents -ef templates/AGENTS.md ]]

# Migrate the original global link after the old tracked file has moved.
unlink "$agents"
ln -s "$PWD/AGENTS.md" "$agents"
./scripts/install.sh
[[ ! -L AGENTS.md ]]
[[ -L $agents && $agents -ef templates/AGENTS.md ]]
echo 'local instructions' > AGENTS.md
./scripts/install.sh
grep -Fxq 'local instructions' AGENTS.md
[[ -L $agents && $agents -ef templates/AGENTS.md ]]

unlink "$agents"
echo 'personal edits' > "$agents"
if ./scripts/install.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fxq 'personal edits' "$agents"
mv "$agents" "$tmp/personal"
ln -s "$tmp/personal" "$agents"
if ./scripts/install.sh >"$tmp/log" 2>&1; then exit 1; fi
[[ $agents -ef $tmp/personal ]]
unlink "$agents"
./scripts/install.sh

./scripts/uninstall.sh >/dev/null
[[ ! -L $skills/architect && -L $skills/other && -f $skills/remove-ai-marks/SKILL.md ]]
mkdir "$skills/tdd"
if ./scripts/install.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fq 'Skill name conflict' "$tmp/log"
[[ ! -L $skills/architect && -d $skills/tdd ]]
echo 'Installer checks passed.'
