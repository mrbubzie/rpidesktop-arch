#!/usr/bin/env bash
set -euo pipefail
test "$(uname -m)" = aarch64
test "$(id -u)" -eq 0
kit=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
out=$(realpath -- "$1")
[[ -d $out && -z $(ls -A -- "$out") ]] || { echo 'Use an empty output directory.' >&2; exit 1; }
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT

pacman-key --init
pacman-key --populate archlinuxarm
if [[ -n ${ARCH_MIRROR:-} ]]; then
  [[ $ARCH_MIRROR == https://* ]] || { echo 'ARCH_MIRROR must use HTTPS.' >&2; exit 1; }
  printf 'Server = %s/$arch/$repo\n' "${ARCH_MIRROR%/}" > /etc/pacman.d/mirrorlist
fi
mapfile -t runtime < <(awk '!/^#/ {for (i = 1; i <= NF; i++) print $i}' "$kit/arch-deps.list")
# GitHub Actions Docker blocks the Landlock filesystem restriction.
pacman --disable-sandbox-filesystem -Syu --needed --noconfirm base-devel curl dpkg gnupg python zstd \
  boost meson ninja python-yaml python-ply python-jinja python-installer python-build pybind11 patchelf "${runtime[@]}"
id rpd-builder >/dev/null 2>&1 || useradd --create-home rpd-builder
cp -a "$kit/." "$scratch/"
chmod 755 "$scratch"
python "$scratch/stage.py" "$scratch/staged"
chown -R rpd-builder:rpd-builder "$scratch"
(cd "$scratch"; runuser -u rpd-builder -- makepkg --nodeps --noconfirm)

bundle="$out/rpd-arch-offline"
mkdir -p "$bundle/repo" "$scratch/resolve/var/lib/pacman" "$scratch/resolve-cache"
shopt -s nullglob
port_packages=("$scratch"/rpd-arch-*.pkg.tar.*)
[[ ${#port_packages[@]} -eq 1 ]]
cp "${port_packages[0]}" "$bundle/repo/"
repo-add "$bundle/repo/rpd-port.db.tar.zst" "$bundle/repo/${port_packages[0]##*/}"
{
  printf '[options]\nArchitecture = aarch64\nSigLevel = Required DatabaseOptional\n'
  printf '[rpd-port]\nSigLevel = PackageOptional DatabaseOptional\nServer = file://%s/repo\n' "$bundle"
  for repo in core extra alarm; do
    printf '[%s]\nInclude = /etc/pacman.d/mirrorlist\n' "$repo"
  done
} > "$scratch/resolve.conf"

# Resolve from an empty local database so packages already installed on the
# build image still make it into the offline repository.
pacman --disable-sandbox-filesystem --config "$scratch/resolve.conf" --root "$scratch/resolve" \
  --dbpath "$scratch/resolve/var/lib/pacman" --gpgdir /etc/pacman.d/gnupg \
  --cachedir "$scratch/resolve-cache" -Syw --noconfirm base rpd-arch
for package in "$scratch"/resolve-cache/*.pkg.tar.*; do
  [[ ${package##*/} == rpd-arch-*.pkg.tar.* ]] && continue
  cp "$package" "$bundle/repo/"
done
rm "$bundle/repo"/rpd-port.{db,files} "$bundle/repo"/rpd-port.{db,files}.tar.zst
python "$kit/retain-signatures.py" "$scratch/resolve/var/lib/pacman/sync" "$bundle/repo"
repo_packages=("$bundle"/repo/*.pkg.tar.zst "$bundle"/repo/*.pkg.tar.xz "$bundle"/repo/*.pkg.tar.gz)
repo-add --include-sigs "$bundle/repo/rpd-offline.db.tar.zst" "${repo_packages[@]}"
cp "$kit/install-offline.sh" "$kit/uninstall-offline.sh" "$kit/README.md" "$kit/upstream-lock.json" "$bundle/"
(
  cd "$bundle"
  for file in repo/*.pkg.tar.zst repo/*.pkg.tar.xz repo/*.pkg.tar.gz; do
    name=$(pacman -Qp -- "$file")
    printf '%s\n' "$name"
  done | LC_ALL=C sort > packages.txt
  find repo -type f -print0 | LC_ALL=C sort -z | xargs -0 sha256sum > SHA256SUMS
  sha256sum packages.txt >> SHA256SUMS
)
