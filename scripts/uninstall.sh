#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<HELP
Usage: ${0##*/} [--dry-run] [--stale-only] [skills-directory]
Remove only links to this checkout from ~/.agents/skills or a custom directory.
  --dry-run     Preview removals without changing files.
  --stale-only  Remove only links whose source no longer contains SKILL.md.
HELP
}

dry_run=false
stale_only=false
while [[ ${1:-} == -* ]]; do
  case "$1" in
    -h|--help) usage; exit 0 ;;
    --dry-run) dry_run=true ;;
    --stale-only) stale_only=true ;;
    *) usage >&2; exit 2 ;;
  esac
  shift
done
if (( $# > 1 )); then usage >&2; exit 2; fi

script=$(realpath -- "${BASH_SOURCE[0]}")
repo=$(dirname -- "$(dirname -- "$script")")
skills=${1:-"$HOME/.agents/skills"}
if [[ ( -e $skills || -L $skills ) && ! -d $skills ]]; then
  printf 'Not a directory: %s\n' "$skills" >&2
  exit 1
fi

shopt -s nullglob
removed=0
for target in "$skills"/*; do
  [[ -L $target ]] || continue
  if "$stale_only" && [[ -f $target/SKILL.md ]]; then continue; fi

  # Compare the stored path too, so retired skills with broken links still match.
  source_dir=$repo/skills/${target##*/}
  [[ $target -ef $source_dir || $(readlink -- "$target") == "$source_dir" ]] || continue

  if "$dry_run"; then
    printf 'Would remove: %s\n' "$target"
  else
    unlink -- "$target"
    printf 'Removed: %s\n' "$target"
  fi
  removed=$((removed + 1))
done

if "$dry_run"; then
  printf 'Dry run: %d links to remove.\n' "$removed"
else
  printf 'Uninstalled: %d links removed.\n' "$removed"
fi
