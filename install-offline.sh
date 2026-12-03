#!/usr/bin/env bash
set -euo pipefail
[[ $(uname -m) == aarch64 ]] || { echo 'This bundle requires aarch64.' >&2; exit 1; }
[[ $(id -u) == 0 ]] || { echo 'Run this script with sudo.' >&2; exit 1; }
bundle=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
case "$bundle" in
  *[$' \t\r\n%#?']*) echo 'Move the bundle to a path without whitespace or URL punctuation.' >&2; exit 1 ;;
esac
cd "$bundle"
sha256sum --quiet --strict -c SHA256SUMS

installed=$(mktemp)
config=$(mktemp)
trap 'rm -f -- "$installed" "$config"' EXIT
pacman -Q | LC_ALL=C sort > "$installed"

# Never implicitly change the target's version of an installed Arch dependency.
# Compare only package names present in both the target and the bundle.
if ! awk '
  NR == FNR { version[$1] = $2; next }
  $1 != "rpd-arch" && ($1 in version) && version[$1] != $2 {
    printf "Version mismatch for %s: installed %s, bundle %s\n", $1, version[$1], $2 > "/dev/stderr"
    failed = 1
  }
  END { exit failed }
' "$installed" packages.txt; then
  echo 'Use an Arch Linux ARM base matching the bundle snapshot.' >&2
  exit 1
fi
cat > "$config" <<CONFIG
[options]
Architecture = aarch64
SigLevel = PackageOptional DatabaseOptional
[rpd-offline]
Server = file://$bundle/repo
CONFIG
pacman --config "$config" -Sy --needed rpd-arch
