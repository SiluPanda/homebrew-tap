#!/usr/bin/env bash
# Update a Homebrew Formula or Cask in SiluPanda/homebrew-tap from a published GitHub Release.
#
# Usage:
#   ./scripts/bump-formula.sh testguard v0.2.0
#   ./scripts/bump-formula.sh cagecheck v0.2.0
#   ./scripts/bump-formula.sh cacheburn v0.1.0
#   ./scripts/bump-formula.sh servecheck v0.2.0
#   ./scripts/bump-formula.sh deskmage v0.2.0
#
# Downloads checksums directly from releases/download/<tag>/ (never unauthenticated api.github.com),
# updates version and SHA-256 hashes in place, and syntax-checks the Ruby file with `ruby -c`.

set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "Usage: $0 <testguard|cagecheck|cacheburn|servecheck|deskmage> <tag>" >&2
  echo "Example: $0 testguard v0.2.0" >&2
  exit 2
fi

TOOL="$1"
RAW_TAG="$2"
TAG="v${RAW_TAG#v}"
VERSION="${TAG#v}"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

lookup_sha() {
  local checksums_file="$1"
  local artifact="$2"
  local sha
  sha="$(awk -v f="$artifact" '{ sub(/^\*/, "", $2) } $2 == f { print $1; exit }' "$checksums_file")"
  if [[ ! "$sha" =~ ^[0-9a-fA-F]{64}$ ]]; then
    echo "error: could not find valid SHA-256 for ${artifact} in ${checksums_file}" >&2
    exit 1
  fi
  printf '%s' "$sha"
}

update_go_formula() {
  local tool="$1"
  local formula_path="${ROOT_DIR}/Formula/${tool}.rb"
  local sums_url="https://github.com/SiluPanda/${tool}/releases/download/${TAG}/checksums.txt"
  local sums_file="${TMP_DIR}/checksums.txt"

  if [[ ! -f "$formula_path" ]]; then
    echo "error: formula not found at ${formula_path}" >&2
    exit 1
  fi

  echo "Fetching ${sums_url}..."
  curl -fsSL "$sums_url" -o "$sums_file"

  local sha_darwin_arm64 sha_darwin_amd64 sha_linux_arm64 sha_linux_amd64
  sha_darwin_arm64="$(lookup_sha "$sums_file" "${tool}_${TAG}_darwin_arm64.tar.gz")"
  sha_darwin_amd64="$(lookup_sha "$sums_file" "${tool}_${TAG}_darwin_amd64.tar.gz")"
  sha_linux_arm64="$(lookup_sha "$sums_file" "${tool}_${TAG}_linux_arm64.tar.gz")"
  sha_linux_amd64="$(lookup_sha "$sums_file" "${tool}_${TAG}_linux_amd64.tar.gz")"

  python3 - "$formula_path" "$VERSION" \
    "$sha_darwin_arm64" "$sha_darwin_amd64" "$sha_linux_arm64" "$sha_linux_amd64" <<'PY'
import re, sys

path, version, da64, dx64, la64, lx64 = sys.argv[1:]
text = open(path, encoding="utf-8").read()

text, n = re.subn(r'version\s+"[^"]+"', f'version "{version}"', text, count=1)
assert n == 1, "version line not found"

replacements = [
    ("darwin_arm64.tar.gz", da64),
    ("darwin_amd64.tar.gz", dx64),
    ("linux_arm64.tar.gz", la64),
    ("linux_amd64.tar.gz", lx64),
]
for suffix, sha in replacements:
    pattern = rf'(url\s+"[^"]*{re.escape(suffix)}"\n\s*sha256\s+)"[0-9a-fA-F]{{64}}"'
    text, count = re.subn(pattern, rf'\1"{sha}"', text, count=1)
    assert count == 1, f"sha256 block for {suffix} not found"

with open(path, "w", encoding="utf-8") as fh:
    fh.write(text)
PY

  ruby -c "$formula_path"
  echo "Updated ${formula_path} to v${VERSION}."
}

update_deskmage_cask() {
  local cask_path="${ROOT_DIR}/Casks/deskmage.rb"
  local sums_url="https://github.com/SiluPanda/deskmage/releases/download/${TAG}/SHA256SUMS"
  local sums_file="${TMP_DIR}/SHA256SUMS"

  if [[ ! -f "$cask_path" ]]; then
    echo "error: cask not found at ${cask_path}" >&2
    exit 1
  fi

  echo "Fetching ${sums_url}..."
  curl -fsSL "$sums_url" -o "$sums_file"

  local sha_dmg
  sha_dmg="$(lookup_sha "$sums_file" "Deskmage-${VERSION}.dmg")"

  python3 - "$cask_path" "$VERSION" "$sha_dmg" <<'PY'
import re, sys

path, version, sha_dmg = sys.argv[1:]
text = open(path, encoding="utf-8").read()

text, n1 = re.subn(r'version\s+"[^"]+"', f'version "{version}"', text, count=1)
text, n2 = re.subn(r'sha256\s+"[0-9a-fA-F]{64}"', f'sha256 "{sha_dmg}"', text, count=1)
assert n1 == 1 and n2 == 1, "version or sha256 line not found in deskmage cask"

with open(path, "w", encoding="utf-8") as fh:
    fh.write(text)
PY

  ruby -c "$cask_path"
  echo "Updated ${cask_path} to v${VERSION}."
}

case "$TOOL" in
  testguard|cagecheck|cacheburn|servecheck)
    update_go_formula "$TOOL"
    ;;
  deskmage)
    update_deskmage_cask
    ;;
  *)
    echo "error: unsupported tool '${TOOL}' (expected testguard, cagecheck, cacheburn, servecheck, or deskmage)" >&2
    exit 2
    ;;
esac

if git -C "$ROOT_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git -C "$ROOT_DIR" --no-pager diff
fi
