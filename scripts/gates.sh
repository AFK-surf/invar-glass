#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
compiler="${PIONC:-pionc}"
result="$(mktemp)"
trap 'rm -f "$result"' EXIT

gate() {
  echo "+ pionc $*"
  "$compiler" "$@" | tee "$result"
  python3 - "$1" "$result" <<'PY'
import json
import re
import sys
with open(sys.argv[2]) as stream:
    result = json.load(stream)
if result.get("ok") is not True:
    sys.exit("Compiler gate failed")
with open("pion.toml") as manifest:
    invar_revs = set(re.findall(r'AFK-surf/invar\.git",\s*rev\s*=\s*"([0-9a-f]{40})"', manifest.read()))
if len(invar_revs) != 1:
    sys.exit(f"Expected one pinned AFK-surf/invar rev in pion.toml, found {sorted(invar_revs)}")
invar_rev12 = next(iter(invar_revs))[:12]
# The pinned Invar facades import their namesakes from pion-packages.
facade_revisions = {"dmath": "0b95a828c11f", "utf16": "c0d083591233"}
for warning in result.get("warnings", []):
    if warning.get("code") != "W_DUPLICATE_PACKAGE":
        continue
    package = warning.get("package")
    if package not in facade_revisions:
        sys.exit(f"Unexpected duplicate package {package}")
    expected = [
        f"git https://github.com/AFK-surf/invar.git@{invar_rev12} (subdir packages/{package})",
        f"git https://github.com/AFK-surf/pion-packages.git@{facade_revisions[package]} (subdir packages/{package})",
    ]
    if sorted(warning.get("sources", [])) != sorted(expected):
        sys.exit(f"Unexpected duplicate sources for {package}")
if sys.argv[1] == "test" and (result.get("failed") != 0 or result.get("deps_skipped") != 0 or result.get("passed") != result.get("total")):
    sys.exit("Workspace has failing or skipped tests")
PY
}

gate fmt --check --json
gate check --json
for package in glass lg kit; do
  gate check --target wasm32 --json "packages/$package"
done
gate test --json
python3 scripts/check_hygiene.py "$@"
