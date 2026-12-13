#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<HELP
Usage: ${0##*/}
Configure Serena, Context7 and Chrome Live for Codex.
Sign in to Context7 in a terminal and choose whether to add Playwright.
HELP
}

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

registered() {
  codex mcp get "$1" >/dev/null 2>&1 || return 1
  printf 'Keeping existing MCP registration: %s\n' "$1"
}

case "${1-}" in
  -h|--help) usage; exit 0 ;;
esac
if (( $# )); then usage >&2; exit 2; fi

for tool in codex uv npx node; do
  command -v "$tool" >/dev/null || fail "Missing required command: $tool"
done
node -e '
  const [major, minor] = process.versions.node.split(".").map(Number)
  if (major < 22 || (major === 22 && minor < 13)) process.exit(1)
' || fail "Context7 requires Node.js 22.13 or newer."
[[ -t 0 && -t 1 ]] || fail "Run setup in a terminal to sign in to Context7."

if ! command -v serena >/dev/null; then
  uv tool install -p 3.13 serena-agent
  bin=$(uv tool dir --bin)
  export PATH="$bin:$PATH"
fi

if ! registered serena; then
  serena=$(command -v serena) || fail "Could not find Serena after installation."
  codex mcp add serena -- "$serena" start-mcp-server --project-from-cwd --context=codex
fi

read -r -p 'Press Enter to sign in to Context7 and configure Codex, or Ctrl+C to stop. '
npx -y ctx7 setup --codex --mcp --stdio -y

if ! registered chrome-live; then
  codex mcp add chrome-live -- npx -y chrome-devtools-mcp@latest \
    --autoConnect --userDataDir="$HOME/.config/chromium"
fi

if ! registered playwright; then
  read -r -p 'Add Playwright MCP for browser automation? [y/N] ' answer
  case "${answer,,}" in
    y|yes) codex mcp add playwright -- npx -y @playwright/mcp@latest ;;
  esac
fi

printf 'Restart Codex and check /mcp for the configured servers.\n'
