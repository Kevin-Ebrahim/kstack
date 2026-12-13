#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<HELP
Usage: ${0##*/} [--dry-run] [serena|context7|chrome-live|playwright|all]
Remove one Codex MCP registration or all four by default.
  --dry-run  Preview removals without changing Codex.
HELP
}

dry_run=false
if [[ ${1-} == --dry-run ]]; then
  dry_run=true
  shift
fi
if (( $# > 1 )); then usage >&2; exit 2; fi
case "${1-all}" in
  -h|--help) usage; exit 0 ;;
  all) servers=(serena context7 chrome-live playwright) ;;
  serena|context7|chrome-live|playwright) servers=("$1") ;;
  *) usage >&2; exit 2 ;;
esac

if ! "$dry_run" && ! command -v codex >/dev/null; then
  printf "Missing required command: codex\n" >&2
  exit 1
fi

for server in "${servers[@]}"; do
  if "$dry_run"; then
    printf 'Would run: codex mcp remove %s\n' "$server"
  else
    codex mcp remove "$server"
  fi
done
if ! "$dry_run"; then
  printf 'Restart Codex to apply the change. Installed tools, skills and login data remain.\n'
fi
