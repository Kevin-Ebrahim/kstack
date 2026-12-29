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
cp -R "$repo"/{scripts,global,marketplace,references,skills,third-party-notices.md} "$tmp/checkout/"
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
(
  export HOME="$tmp/kstack-only" CODEX_HOME="$tmp/kstack-only/.codex"
  ./scripts/install.sh --kstack-only
  [[ -L $CODEX_HOME/AGENTS.md && -L $HOME/.agents/skills/architect ]]
  [[ ! -e $HOME/calls && ! -e $HOME/Repos ]]
)
./scripts/install.sh
[[ -L $agents && $agents -ef global/AGENTS.md ]]
[[ ! -e AGENTS.md && ! -L AGENTS.md ]]
for path in skills/*/SKILL.md; do
  [[ $HOME/.agents/$path -ef $path ]]
done
for path in skills/*/shared; do
  [[ $HOME/.agents/$path -ef references ]]
done
[[ ! -e $skills/references && ! -e $skills/principle-prove-it-works ]]
python3 - <<'PY'
from pathlib import Path
import yaml

installed = Path.home() / ".agents/skills"
for name in ("bro", "in-your-own-words", "interrogate", "sharpen", "show-me-your-work", "unslop"):
    skill = installed / name
    settings = yaml.safe_load((skill / "agents/openai.yaml").read_text())
    assert settings["policy"]["allow_implicit_invocation"] is False, name
    header = (skill / "SKILL.md").read_text().split("---", 2)[1]
    assert yaml.safe_load(header)["disable-model-invocation"] is True, name
PY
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
mv references/typescript-patterns.md "$tmp/"
if ./scripts/doctor.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fq 'references/typescript.md -> typescript-patterns.md' "$tmp/log"
mv "$tmp/typescript-patterns.md" references/
mv references/prove-it-works.md "$tmp/"
if ./scripts/doctor.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fq 'skills/debug/SKILL.md -> shared/prove-it-works.md' "$tmp/log"
mv "$tmp/prove-it-works.md" references/
echo 'Use `$missing-workflow`.' >> global/AGENTS.md
if ./scripts/doctor.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fq 'missing-workflow' "$tmp/log"
cp "$repo/global/AGENTS.md" global/AGENTS.md
unlink "$skills/architect"
if ./scripts/doctor.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fq './scripts/install.sh --dry-run' "$tmp/log"
ln -s "$PWD/skills/architect" "$skills/architect"
cp -R skills/architect "$skills/duplicate"
if ./scripts/doctor.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fq 'architect in ' "$tmp/log"
mv "$skills/duplicate" "$tmp/duplicate"

git init -q .
git add -- global/AGENTS.md
echo 'tracked edit' >> "$agents"
grep -Fxq 'tracked edit' global/AGENTS.md
[[ $(git diff --name-only) == global/AGENTS.md ]]
unlink "$agents"
cp global/AGENTS.md "$agents"
if ./scripts/doctor.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fq 'Global instructions' "$tmp/log"
grep -Fq './scripts/install.sh --dry-run' "$tmp/log"
ln -s "$agents" AGENTS.md
unlink "$skills/debug"
unlink "$skills/redesign"
ln -s "$PWD/skills/principle-fix-root-causes" "$skills/principle-fix-root-causes"
ln -s "$PWD/skills/principle-prove-it-works" "$skills/principle-prove-it-works"
ln -s "$PWD/skills/figure-it-out" "$skills/figure-it-out"
ln -s "$tmp/other" "$skills/other"
cp "$HOME/calls" "$tmp/before-upgrade"
./scripts/install.sh --upgrade --kstack-only --dry-run >/dev/null
[[ ! -L $agents && -L AGENTS.md && -L $skills/principle-fix-root-causes && ! -L $skills/debug ]]
./scripts/install.sh --upgrade --kstack-only >/dev/null
[[ ! -L AGENTS.md && ! -L $skills/principle-fix-root-causes && ! -L $skills/figure-it-out && -L $skills/other ]]
[[ $skills/debug -ef skills/debug && $skills/redesign -ef skills/redesign ]]
[[ ! -L $skills/principle-prove-it-works && $skills/debug/shared/prove-it-works.md -ef references/prove-it-works.md ]]
cmp "$HOME/calls" "$tmp/before-upgrade"
[[ -f $skills/remove-ai-marks/SKILL.md && -f $skills/clean-user-facing-text/SKILL.md ]]
./scripts/install.sh
[[ -L $agents && $agents -ef global/AGENTS.md ]]

# Both previous targets can disappear when the checkout is updated.
for old in templates/AGENTS.md AGENTS.md; do
  ln -sfT "$PWD/$old" "$agents"
  ./scripts/install.sh --upgrade --dry-run >/dev/null
  [[ -L $agents && ! -e $agents ]]
  ./scripts/install.sh --upgrade >/dev/null
  [[ ! -L AGENTS.md && -L $agents && $agents -ef global/AGENTS.md ]]
done
mkdir templates
echo 'unmerged edits' > templates/AGENTS.md
ln -sfT "$PWD/templates/AGENTS.md" "$agents"
if ./scripts/install.sh >"$tmp/log" 2>&1; then exit 1; fi
[[ $agents -ef templates/AGENTS.md ]]
grep -Fxq 'unmerged edits' "$agents"
cp global/AGENTS.md templates/AGENTS.md
./scripts/install.sh
[[ $agents -ef global/AGENTS.md ]]
cp global/AGENTS.md AGENTS.md
if ./scripts/doctor.sh >"$tmp/log" 2>&1; then exit 1; fi
grep -Fq 'duplicates the global instructions' "$tmp/log"
echo 'local instructions' > AGENTS.md
./scripts/install.sh
grep -Fxq 'local instructions' AGENTS.md
[[ -L $agents && $agents -ef global/AGENTS.md ]]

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
