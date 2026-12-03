#!/usr/bin/env bash
set -euo pipefail

case "${1:-}" in
  -h|--help)
    printf '%s\n' 'Usage: sudo ./uninstall-offline.sh [--remove-unused]' \
      'By default, remove only rpd-arch.' \
      'With --remove-unused, also let pacman remove unused dependencies.'
    exit 0
    ;;
  '') remove_flags=-R ;;
  --remove-unused) remove_flags=-Rs ;;
  *) printf 'Unknown option: %s\n' "$1" >&2; exit 2 ;;
esac
if (( $# > 1 )); then
  printf '%s\n' 'Expected at most one option.' >&2
  exit 2
fi

if [[ $(id -u) != 0 ]]; then
  printf '%s\n' 'Run this script with sudo from a TTY or SSH.' >&2
  exit 1
fi

if ! pacman -Qq rpd-arch >/dev/null; then
  printf '%s\n' 'rpd-arch is not installed or pacman could not read its local database.' >&2
  exit 1
fi

exec pacman "$remove_flags" rpd-arch
