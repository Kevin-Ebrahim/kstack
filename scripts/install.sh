#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<HELP
Usage: ${0##*/} [--dry-run] [--upgrade]
Install kstack, Impeccable, Matt Pocock's plugin, Emil Kowalski's skills
and watermarks-remover globally for Codex.
  --dry-run  Preview changes without writing files.
  --upgrade  Also remove retired kstack links from this checkout.
HELP
}

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

exists() {
  [[ -e $1 || -L $1 ]]
}

run() {
  if "$dry_run"; then
    printf 'Would run:'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

dry_run=false
upgrade=false
for arg in "$@"; do
  case "$arg" in
    -h|--help) usage; exit 0 ;;
    --dry-run) dry_run=true ;;
    --upgrade) upgrade=true ;;
    *) usage >&2; exit 2 ;;
  esac
done

script=$(realpath -- "${BASH_SOURCE[0]}")
repo=$(dirname -- "$(dirname -- "$script")")
skills=$HOME/.agents/skills
agents=${CODEX_HOME:-$HOME/.codex}/AGENTS.md
backup=$agents.kstack-backup
watermarks=$HOME/Repos/watermarks-remover
url=https://github.com/guillaumemeyer/watermarks-remover.git
text_skills=(clean-user-facing-text remove-ai-marks)

# Check dependencies and conflicts before changing any links.
if ! "$dry_run"; then
  for tool in git python3 npx codex; do
    command -v "$tool" >/dev/null || fail "Missing required command: $tool"
  done
fi

if exists "$watermarks"; then
  [[ -d $watermarks/.git && -f $watermarks/install_skill.py &&
     $(git -C "$watermarks" remote get-url origin) == "$url" ]] ||
    fail "Cannot reuse watermarks-remover checkout: $watermarks"
  for name in "${text_skills[@]}"; do
    [[ -f $watermarks/skills/$name/SKILL.md ]] || fail "Missing watermarks-remover skill: $name"
  done
fi

[[ -f $repo/AGENTS.md ]] || fail "Missing source: $repo/AGENTS.md"
for dir in "$skills" "${agents%/*}"; do
  if exists "$dir" && [[ ! -d $dir ]]; then
    fail "Not a directory: $dir"
  fi
done
link_agents=true
if [[ -L $agents && $agents -ef $repo/AGENTS.md ]]; then
  link_agents=false
elif exists "$agents"; then
  [[ ! -d $agents || -L $agents ]] || fail "Destination is a directory: $agents"
  ! exists "$backup" || fail "Existing backup would be overwritten: $backup"
fi

shopt -s nullglob
files=("$repo"/skills/*/SKILL.md)
(( ${#files[@]} )) || fail "No skills found in $repo/skills"
pending=()
for file in "${files[@]}"; do
  source_dir=${file%/SKILL.md}
  target=$skills/${source_dir##*/}
  [[ -L $target && $target -ef $source_dir ]] && continue
  ! exists "$target" || fail "Skill name conflict: $target"
  pending+=("$source_dir")
done

run mkdir -p -- "$skills" "${agents%/*}"
for source_dir in "${pending[@]}"; do
  run ln -sT -- "$source_dir" "$skills/${source_dir##*/}"
done
if "$link_agents"; then
  if exists "$agents"; then
    run mv -T -- "$agents" "$backup"
  fi
  run ln -sT -- "$repo/AGENTS.md" "$agents"
fi

if "$upgrade"; then
  cleanup=(--stale-only)
  if "$dry_run"; then cleanup+=(--dry-run); fi
  "$repo/scripts/uninstall.sh" "${cleanup[@]}" "$skills"
fi

cd -- "$repo"
run npx --yes impeccable install --providers=codex --scope=global
run codex plugin marketplace add mattpocock/skills
run codex plugin add mattpocock-skills@mattpocock
run npx --yes skills@latest add emilkowalski/skills --global --agent codex --skill '*' --yes

if [[ ! -d $watermarks ]]; then
  run mkdir -p -- "${watermarks%/*}"
  run git clone --depth 1 -- "$url" "$watermarks"
fi
for name in "${text_skills[@]}"; do
  exists "$skills/$name" && continue
  run python3 "$watermarks/install_skill.py" --skill "$name" --target codex
done
