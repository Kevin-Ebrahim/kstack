#!/usr/bin/env bash
set -euo pipefail

for tool in git node npx codex python3; do
  command -v "$tool" >/dev/null || { echo "Missing tool: $tool. Install it or add it to PATH." >&2; exit 1; }
done
echo "✓ Git, Node.js, npx, Codex and Python available"

cd -- "$(dirname -- "$(realpath -- "${BASH_SOURCE[0]}")")/.."
exec python3 - <<'PY'
import os
import re
import shutil
import sys
from pathlib import Path

try:
    import tomllib
    import yaml
except ImportError:
    sys.exit("The health check requires Python 3.11+ and PyYAML.")

repo = Path.cwd()
codex = Path(os.environ.get("CODEX_HOME") or Path.home() / ".codex")
links = Path.home() / ".agents/skills"
problems = []


def check(label, failures, hint=None):
    if failures:
        problems.extend(failures)
        for item in failures:
            print(f"✗ {label}: {item}")
        if hint:
            print(f"  {hint}")
    else:
        print(f"✓ {label}")


def metadata(path, text):
    try:
        values = yaml.safe_load(text)
    except yaml.YAMLError:
        sys.exit(f"Invalid YAML in {path}")
    if not isinstance(values, dict):
        sys.exit(f"Expected YAML metadata in {path}")
    return values


preview = "Preview changes and check for conflicts with ./scripts/install.sh --dry-run"
instructions_hint = None
agents = codex / "AGENTS.md"
errors = []
source = repo / "global/AGENTS.md"
if not source.is_file() or source.is_symlink():
    errors.append(f"Restore the tracked file at {source}")
elif not agents.is_symlink() or agents.resolve(strict=False) != source:
    errors.append(f"{agents} should link to {source}")
    instructions_hint = preview
local = repo / "AGENTS.md"
if local.is_symlink():
    errors.append("unexpected checkout link")
    instructions_hint = preview
elif local.is_file() and source.is_file() and local.read_bytes() == source.read_bytes():
    errors.append("checkout AGENTS.md duplicates the global instructions")
check("Global instructions", errors, instructions_hint)

sources = sorted((repo / "skills").glob("*/SKILL.md"))
if not sources:
    sys.exit("No kstack skills found.")
kstack = {path.parent.name for path in sources}
errors = []
manual = 0
for source in sources:
    name = source.parent.name
    target = links / name
    if not target.is_symlink() or target.resolve() != source.parent:
        errors.append(f"{target} should link to {source.parent}")
    settings = source.parent / "agents/openai.yaml"
    if settings.exists():
        policy = metadata(settings, settings.read_text()).get("policy", {})
        manual += policy.get("allow_implicit_invocation") is False
check(f"{len(sources)} kstack skills ({len(sources) - manual} automatic, {manual} manual)", errors, preview)

broken = []
names = {}
errors = []
for root in (links, codex / "skills"):
    for folder in sorted(root.glob("*")):
        if folder.is_symlink() and not folder.exists():
            broken.append(str(folder))
            continue
        source = folder / "SKILL.md"
        if not source.is_file():
            continue
        header = re.match(r"^---\n(.*?)\n---[ \t]*$", source.read_text(), re.M | re.S)
        name = metadata(source, header[1]).get("name") if header else None
        if not isinstance(name, str) or not name:
            errors.append(f"missing skill name in {source}")
            continue
        if root == links and folder.name in kstack and name != folder.name:
            errors.append(f"{source} declares {name}, expected {folder.name}")
        names.setdefault(name, set()).add(source.resolve())
check("Local skill links", broken)
for name, paths in names.items():
    if len(paths) > 1:
        errors.append(f"{name} in {', '.join(map(str, sorted(paths)))}")
check("Unique local skill names", errors)

if agents.is_file():
    routes = set(re.findall(r"`\$([a-z][a-z0-9-]*)`", agents.read_text()))
    # Context7 is an optional external skill.
    missing = routes - names.keys() - {"context7-mcp"}
    check("Global skill references", sorted(missing), "Check the skill names in global/AGENTS.md and the installed links.")

errors = []
count = 0
for root in (repo / "skills", repo / "references", repo / "marketplace"):
    for path in root.rglob("*.md"):
        text = re.sub(r"```.*?```", "", path.read_text(), flags=re.S)
        for ref in re.findall(r"\]\(([^)]+)\)", text):
            target = ref.split("#")[0]
            if target.endswith(".md") and "://" not in target:
                count += 1
                if not (path.parent / target).is_file():
                    errors.append(f"{path.relative_to(repo)} -> {target}")
check(f"{count} local Markdown links", errors)

try:
    config = tomllib.loads((codex / "config.toml").read_text())
except (OSError, tomllib.TOMLDecodeError) as exc:
    sys.exit(f"Cannot read Codex configuration: {exc}")
print("✓ Codex configuration parses")
market = config.get("marketplaces", {}).get("kstack", {})
plugin = config.get("plugins", {}).get("mattpocock-skills@kstack", {})
errors = []
if market.get("source") != str(repo / "marketplace") or not plugin.get("enabled"):
    errors.append("register this checkout and enable mattpocock-skills@kstack")
check("Bundled Matt Pocock plugin", errors, preview)

enabled = []
errors = []
for name, server in config.get("mcp_servers", {}).items():
    if server.get("enabled", True):
        enabled.append(name)
        if "command" in server and not shutil.which(server["command"]):
            errors.append(f"{name} command missing. Install {server['command']} or correct its path in config.toml")
check("MCP registrations: " + (", ".join(enabled) or "none"), errors)
sys.exit(1 if problems else 0)
PY
