pkgname=rpd-arch
pkgver=2026.12.03
pkgrel=34
pkgdesc='Raspberry Pi OS Trixie Wayland desktop adapted for Arch Linux ARM'
arch=('aarch64')
url='https://github.com/raspberrypi-ui/rpd-metas'
license=('custom')
mapfile -t depends < <(awk '!/^#/ {for (i=1; i<=NF; i++) print $i}' "$startdir/arch-deps.list")
conflicts=('pcmanfm' 'pcmanfm-gtk3' 'raspi-config' 'rpi-connect' 'thonny' 'rpicam-apps')
provides=('pcmanfm' 'rpi-connect' 'thonny' 'rpicam-apps')
options=('!strip' '!debug')
makedepends=('boost' 'meson' 'ninja' 'python-yaml' 'python-ply' 'python-jinja' 'python-installer' 'python-build' 'python-wheel' 'pybind11' 'patchelf')
source=(
  'pi-apps-353da562.tar.gz::https://codeload.github.com/Botspot/pi-apps/tar.gz/353da562cb1e600aad6967f8df9feb3c0631bae7'
  'https://archive.raspberrypi.com/debian/pool/main/r/raspi-config/raspi-config_20261026+2.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/g/gui-updater/gui-updater_1.7.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/p/pplug-bluetooth/pplug-bluetooth_1.15.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/m/mate-polkit/mate-polkit_1.26.1-3+rpt3_arm64.deb'
  'https://archive.raspberrypi.com/debian/pool/main/m/mate-polkit/mate-polkit-common_1.26.1-3+rpt3_all.deb'
  'https://archive.raspberrypi.com/debian/pool/main/p/pipanel/pipanel_2.28.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/p/pi-greeter/pi-greeter_1.3.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/r/rp-prefapps/rp-prefapps_1.22.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/p/pplug-menu/pplug-menu_1.27.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/r/rasputin/rasputin_1.11.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/p/pplug-updater/pplug-updater_1.15.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/w/wf-panel-pi/wf-panel-pi_1.43.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/r/rpcc/rpcc_0.22.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/libc/libcamera/libcamera_0.8.0+rpt20261104.orig.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/r/rpicam-apps/rpicam-apps_1.15.0.orig.tar.xz'
  'https://archive.raspberrypi.com/debian/pool/main/r/rp-bookshelf/rp-bookshelf_1.10.tar.xz'
  'https://files.pythonhosted.org/packages/22/7a/287149f4f34a308426c789228da6e1c9ea5149799507e8c0340aaef7da4a/thonny-5.0.1.tar.gz'
  'https://files.pythonhosted.org/packages/28/6a/eaa680dc6b51fd82a4cc33d0f50e02b53714a39b7c1daf5751c4ffefd9bd/thonny-5.0.1-py3-none-any.whl'
  'https://archive.raspberrypi.com/debian/pool/main/k/kms++/kms++_0~git20250807.1813ada.orig.tar.xz'
  'https://files.pythonhosted.org/packages/a7/36/4cc31f6a19e1894a98b8405179c590e8e223e0bcbeb1fa13ccb1bcfb45d9/simplejpeg-1.10.1-cp314-cp314-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl'
  'https://files.pythonhosted.org/packages/c0/65/2670c465c8a63a23eb3a5e5547262e247e1aa2d3889a0a6781da9109d5f7/pidng-4.0.9.tar.gz'
)
noextract=('mate-polkit_1.26.1-3+rpt3_arm64.deb' 'mate-polkit-common_1.26.1-3+rpt3_all.deb' 'thonny-5.0.1-py3-none-any.whl' 'simplejpeg-1.10.1-cp314-cp314-manylinux2014_aarch64.manylinux_2_17_aarch64.manylinux_2_28_aarch64.whl')
sha256sums=(
  '51b715bc1e0dced80548fe61e070bf8a92aabdb49725a0b16d302c67486257b5'
  '092356e7551d4feac41790f88d8384b8cbe223dc27633239ba4cca32be996c95'
  '4313c58f66ebc5d09b23502a74f8d8ad06a6c493a46d2f384663fb4ce5bfa9f1'
  '63d73a1b9d713867913c0b13dde7e53790b1f834f2648ae063909dc0293e121b'
  '392796c0645ac6c58632e1268359f9f9442a4e5b6fdced164bfd65657525ddcb'
  '7cf1d4e58115fe6cffff0f5c771d1fdca6f5204b3fda3f4f6682a10b105e7dd0'
  '7b9c36974d3e8b817091d673ffbdfa0c3dd2e4ab4a54a2d77beca2085a6bb532'
  '9d8b3a81f20ea1dfc7960056cdd783e1ac77da0f002deacb2d50f214b3c50119'
  'bbd8665cf621f7f77433799d27ff11fecd66138f0559806bdea2cd633ab5ce14'
  '90e3e42ef5f7da9ac1229288330dba4d1482e214238d93aa62424cb6a46face9'
  '433b5e032ecd561d04b5f7095b5ddbd19b2283cebe95364e5411a4b17006969a'
  '176956d4eb612d8f1ce8ae0a254ebdf0c0a7f805f6381718623ee8e80f5d11f0'
  '2cd58de9503bf5b45c8efdcf336dfbb953e79d172dd535e24f359c867fb68301'
  'f9c28f21a4aa11414f499c3094e468b1020a8af8dae1969304e32bf3257cfe78'
  '46424498eacf4659fdb1b53ff677817269b6c2f1581da604d93ca147d7b8b325'
  'a60d47518aa39fc946ea288fd51eade228b3a10e3ba9a095e14f2160e6b64b24'
  '430ad5ac43f17930ce09890d9491f66014a4e46ccf12f9ec60a8fb9a7eb4d275'
  '1ec1c403a1bd14ad9b52f587dff0cf4157b9fb8dc83dddfdfcbcbc20af115e4a'
  '94eb9fc3d9f45acffcda51c17e75f56bb4b14427fee0467e14fb4f6210c33041'
  'f986d4626b017e63bedb43d1ce3a14b7868f484ceff965a0b4a3d57ee93141d7'
  '62dce860ee234ce8ac9281632f11bd91c35ed279c30da9a7388b7727a6c8577b'
  '560eb008086f8a715fd9e1ab998817a7d4c8500a7f161b9ce6af5ab27501f82c'
)
backup=(
  'etc/lightdm/lightdm.conf.d/60-rpd-arch.conf'
  'etc/chromium/policies/managed/rpd-arch-bookmarks.json'
  'etc/lightdm/pi-greeter.conf'
  'etc/rpi-connect/wayvnc.config'
  'etc/xdg/pcmanfm/default/pcmanfm.conf'
  'etc/xdg/pcmanfm/default/desktop-items-0.conf'
  'etc/xdg/rpd-arch/gtk-3.0/settings.ini'
  'etc/xdg/rpd-arch/labwc/autostart'
  'etc/xdg/rpd-arch/labwc/rc.xml'
  'etc/xdg/rpd-arch/xsettingsd.conf'
  'etc/xdg/wf-panel-pi/wf-panel-pi.ini'
)

prepare() {
  patch --directory="$srcdir/raspi-config" --strip=1 < "$startdir/ports/arch-raspi-config.patch"
  patch --directory="$srcdir/gui-updater" --strip=1 < "$startdir/ports/arch-gui-updater.patch"
  patch --directory="$srcdir/pplug-bluetooth" --strip=1 < "$startdir/ports/arch-bluetooth.patch"
  patch --directory="$srcdir/appset" --strip=1 < "$startdir/ports/pipanel-dock-osk.patch"
  patch --directory="$srcdir/pi-greeter" --strip=1 < "$startdir/ports/pi-greeter-session.patch"
  patch --directory="$srcdir/rp-prefapps" --strip=1 < "$startdir/ports/arch-prefapps.patch"
  patch --directory="$srcdir/pplug-menu" --strip=1 < "$startdir/ports/classic-menu-overflow.patch"
  patch --directory="$srcdir/pplug-updater" --strip=1 < "$startdir/ports/arch-updater.patch"
  patch --directory="$srcdir/rpcc" --strip=1 < "$startdir/ports/rpcc-compact.patch"
  patch --directory="$srcdir/rasputin" --strip=1 < "$startdir/ports/rasputin-wayland-keyboard.patch"
}

build() {
  cc -std=gnu17 $CPPFLAGS $CFLAGS $LDFLAGS \
    '-DGETTEXT_PACKAGE="gui-updater"' '-DPACKAGE_LOCALE_DIR="/usr/share/locale"' \
    '-DPACKAGE_DATA_DIR="/usr/share/gui-updater"' \
    $(pkg-config --cflags gtk+-3.0) "$srcdir/gui-updater/src/updater.c" \
    $(pkg-config --libs gtk+-3.0) -o "$srcdir/gui-updater-arch"

  cc -std=gnu17 -D_GNU_SOURCE $CPPFLAGS $CFLAGS $LDFLAGS \
    '-DGETTEXT_PACKAGE="pi-greeter"' '-DLOCALEDIR="/usr/share/locale"' \
    '-DGREETER_DATA_DIR="/usr/share/pi-greeter"' '-DCONFIG_FILE="/etc/lightdm/pi-greeter.conf"' \
    $(pkg-config --cflags gtk+-3.0 gmodule-export-2.0 gio-unix-2.0 liblightdm-gobject-1 x11 gtk-layer-shell-0) \
    "$srcdir/pi-greeter/src/pi-greeter.c" \
    $(pkg-config --libs gtk+-3.0 gmodule-export-2.0 gio-unix-2.0 liblightdm-gobject-1 x11 gtk-layer-shell-0) \
    -o "$srcdir/pi-greeter-arch"

  meson setup --wrap-mode=nodownload --prefix=/usr "$srcdir/prefapps-build" "$srcdir/rp-prefapps"
  meson compile -C "$srcdir/prefapps-build" rp-prefapps

  meson setup --wrap-mode=nodownload --prefix=/usr --libdir=lib/aarch64-linux-gnu \
    "$srcdir/pipanel-build" "$srcdir/appset"
  meson compile -C "$srcdir/pipanel-build" rpcc_pipanel

  local updater_src="$srcdir/pplug-updater/src"
  local panel_headers="$srcdir/wf-panel-pi/src/wf-panel-pi"
  local -a updater_defines=(
    '-DPACKAGE_DATA_DIR="/usr/share/wf-panel-pi"'
    '-DPACKAGE_LOCALE_DIR="/usr/share/locale"'
    '-DPLUGIN_NAME="updater"'
    '-DGETTEXT_PACKAGE="wfplug_updater"'
  )
  cc -std=gnu17 -D_GNU_SOURCE -fPIC $CPPFLAGS $CFLAGS "${updater_defines[@]}" \
    $(pkg-config --cflags gtk+-3.0 gtk-layer-shell-0) -I"$panel_headers" \
    -c "$updater_src/updater.c" -o "$srcdir/rpd-updater.o"
  c++ -std=c++17 -D_GNU_SOURCE -fPIC -shared $CPPFLAGS $CXXFLAGS $LDFLAGS "${updater_defines[@]}" \
    $(pkg-config --cflags gtkmm-3.0 gtk-layer-shell-0) -I"$panel_headers" \
    "$updater_src/updater.cpp" "$srcdir/rpd-updater.o" \
    $(pkg-config --libs gtkmm-3.0 gtk-layer-shell-0) -o "$srcdir/libupdater.so"

  local bluetooth_src="$srcdir/pplug-bluetooth/src"
  local -a bluetooth_defines=(
    '-DPACKAGE_DATA_DIR="/usr/share/wf-panel-pi"'
    '-DGETTEXT_PACKAGE="wfplug_bluetooth"'
    '-DPACKAGE_LOCALE_DIR="/usr/share/locale"'
    '-DPLUGIN_NAME="bluetooth"'
  )
  cc -std=gnu17 -D_GNU_SOURCE -fPIC $CPPFLAGS $CFLAGS "${bluetooth_defines[@]}" \
    $(pkg-config --cflags gtk+-3.0 gtk-layer-shell-0) -I"$panel_headers" \
    -c "$bluetooth_src/bluetooth.c" -o "$srcdir/rpd-bluetooth.o"
  c++ -std=c++17 -D_GNU_SOURCE -fPIC -shared $CPPFLAGS $CXXFLAGS $LDFLAGS "${bluetooth_defines[@]}" \
    $(pkg-config --cflags gtkmm-3.0 gtk-layer-shell-0) -I"$panel_headers" \
    "$bluetooth_src/bluetooth.cpp" "$srcdir/rpd-bluetooth.o" \
    $(pkg-config --libs gtkmm-3.0 gtk-layer-shell-0) -o "$srcdir/libbluetooth.so"

  local menu_src="$srcdir/pplug-menu/src"
  local -a menu_defines=(
    '-DPACKAGE_DATA_DIR="/usr/share/wf-panel-pi"'
    '-DPACKAGE_LOCALE_DIR="/usr/share/locale"'
    '-DPLUGIN_NAME="smenu"'
    '-DGETTEXT_PACKAGE="wfplug_smenu"'
    -DUSES_MENUCACHE
  )
  local -a menu_objects=()
  local unit
  for unit in smenu gtk-launch properties; do
    cc -std=gnu17 -D_GNU_SOURCE -fPIC $CPPFLAGS $CFLAGS "${menu_defines[@]}" \
      $(pkg-config --cflags gtk+-3.0 gtk-layer-shell-0 libmenu-cache) -I"$panel_headers" \
      -c "$menu_src/$unit.c" -o "$srcdir/rpd-menu-$unit.o"
    menu_objects+=("$srcdir/rpd-menu-$unit.o")
  done
  c++ -std=c++17 -D_GNU_SOURCE -fPIC -shared $CPPFLAGS $CXXFLAGS $LDFLAGS "${menu_defines[@]}" \
    $(pkg-config --cflags gtkmm-3.0 gtk-layer-shell-0 libmenu-cache) -I"$panel_headers" \
    "$menu_src/smenu.cpp" "${menu_objects[@]}" \
    $(pkg-config --libs gtkmm-3.0 gtk-layer-shell-0 libmenu-cache) -o "$srcdir/libsmenu.so"

  meson setup --wrap-mode=nodownload --prefix=/usr --libdir=lib/aarch64-linux-gnu \
    "$srcdir/rpcc-build" "$srcdir/rpcc"
  meson compile -C "$srcdir/rpcc-build" rpcc
  meson setup --wrap-mode=nodownload --prefix=/usr --libdir=lib/aarch64-linux-gnu \
    "$srcdir/rasputin-build" "$srcdir/rasputin"
  meson compile -C "$srcdir/rasputin-build" rpcc_rasputin

  python -c 'import sys; assert sys.version_info[:2] == (3, 14), "Refresh the ARM64 camera wheel pins for this Arch Python version"'

  install -d "$srcdir/camera-image/usr/bin"
  bash "$startdir/ports/build-camera.sh" "$srcdir" "$srcdir/camera-image"
  meson setup --wrap-mode=nodownload --prefix=/usr "$srcdir/bookshelf-build" "$srcdir/bookshelf"
  meson compile -C "$srcdir/bookshelf-build"
  meson setup --wrap-mode=nodownload --prefix=/usr --libdir=lib \
    -Dpykms=enabled -Dutils=false -Domap=disabled \
    "$srcdir/kmsxx-build" "$srcdir/kms++-0~git20250807.1813ada"
  meson compile -C "$srcdir/kmsxx-build"
  (cd "$srcdir/pidng-4.0.9"; python -m build --wheel --no-isolation)
}

package() {
  python "$startdir/ports/package-pi-apps.py" \
    "$srcdir/pi-apps-353da562cb1e600aad6967f8df9feb3c0631bae7" \
    "$startdir/ports/pi-apps-packages.tsv" "$pkgdir"
  # Use the stock Raspberry Pi agent and translations. labwc starts it from the
  # session autostart, so the Debian XDG launcher is unnecessary here.
  local mate_payload="$srcdir/mate-polkit-payload"
  dpkg-deb -x "$srcdir/mate-polkit_1.26.1-3+rpt3_arm64.deb" "$mate_payload"
  dpkg-deb -x "$srcdir/mate-polkit-common_1.26.1-3+rpt3_all.deb" "$mate_payload"
  install -Dm755 "$mate_payload/usr/libexec/polkit-mate-authentication-agent-1" \
    "$pkgdir/usr/libexec/rpd-mate-authentication-agent"
  # Relocate only the pinned binary's gettext directory to avoid sharing
  # file ownership with an installed Arch mate-polkit package.
  python - "$pkgdir/usr/libexec/rpd-mate-authentication-agent" <<'PYTHON'
from pathlib import Path
import sys

agent = Path(sys.argv[1])
original = b"/usr/share/locale\0"
private = b"/usr/lib/rpd-l10n\0"
data = agent.read_bytes()
if len(original) != len(private) or data.count(original) != 1:
    raise SystemExit("Unexpected gettext directory in Raspberry Pi MATE agent")
agent.write_bytes(data.replace(original, private))
PYTHON
  install -d "$pkgdir/usr/lib/rpd-l10n"
  cp -a "$mate_payload/usr/share/locale/." "$pkgdir/usr/lib/rpd-l10n/"
  install -Dm644 "$mate_payload/usr/share/doc/mate-polkit/copyright" \
    "$pkgdir/usr/share/licenses/rpd-arch/mate-polkit"
  cp -a "$startdir/staged/." "$srcdir/camera-image/." "$pkgdir/"
  install -m755 "$srcdir/pipanel-build/src/librpcc_pipanel.so" \
    "$pkgdir/usr/lib/aarch64-linux-gnu/rpcc/librpcc_pipanel.so"
  install -m755 "$srcdir/pi-greeter-arch" "$pkgdir/usr/bin/pi-greeter"
  install -m755 "$srcdir/prefapps-build/src/rp-prefapps" "$pkgdir/usr/bin/rp-prefapps"
  install -m755 "$srcdir/libsmenu.so" "$pkgdir/usr/lib/aarch64-linux-gnu/wf-panel-pi/libsmenu.so"
  install -Dm755 "$srcdir/raspi-config/raspi-config" "$pkgdir/usr/bin/raspi-config"
  install -Dm644 "$srcdir/raspi-config/LICENSE" "$pkgdir/usr/share/licenses/rpd-arch/raspi-config"
  install -d "$pkgdir/usr/lib/modules-load.d"
  printf '%s\n' i2c-dev > "$pkgdir/usr/lib/modules-load.d/rpd-i2c.conf"
  install -m755 "$srcdir/gui-updater-arch" "$pkgdir/usr/bin/gui-updater"
  install -Dm644 "$srcdir/gui-updater/data/gui-updater.ui" "$pkgdir/usr/share/gui-updater/gui-updater.ui"
  install -Dm644 "$srcdir/pplug-updater/data/lxplug-updater.ui" "$pkgdir/usr/share/wf-panel-pi/ui/lxplug-updater.ui"
  install -m755 "$srcdir/libbluetooth.so" "$pkgdir/usr/lib/aarch64-linux-gnu/wf-panel-pi/libbluetooth.so"
  install -m755 "$srcdir/libupdater.so" "$pkgdir/usr/lib/aarch64-linux-gnu/wf-panel-pi/libupdater.so"
  install -m755 "$srcdir/rpcc-build/src/rpcc" "$pkgdir/usr/bin/rpcc"
  install -m755 "$srcdir/rasputin-build/src/librpcc_rasputin.so" \
    "$pkgdir/usr/lib/aarch64-linux-gnu/rpcc/librpcc_rasputin.so"
  # Raspberry Pi's hotspot dialog is a downstream libnma addition.
  local panel_lib="$pkgdir/usr/lib/aarch64-linux-gnu/wf-panel-pi/libnetman.so"
  local private_lib=/usr/lib/rpd-compat/libnma.so.0
  test -f "$pkgdir$private_lib"
  patchelf --set-soname libnma-rpd.so.0 "$pkgdir${private_lib}.0.0"
  patchelf --replace-needed libnma.so.0 "$private_lib" "$panel_lib"
  patchelf --print-needed "$panel_lib" | grep -Fx "$private_lib"
  DESTDIR="$pkgdir" meson install --no-rebuild -C "$srcdir/bookshelf-build"
  DESTDIR="$pkgdir" meson install --no-rebuild -C "$srcdir/kmsxx-build"
  install -Dm644 "$srcdir/kms++-0~git20250807.1813ada/LICENSE" "$pkgdir/usr/share/licenses/rpd-arch/kmsxx"
  install -Dm644 "$srcdir/pidng-4.0.9/LICENSE" "$pkgdir/usr/share/licenses/rpd-arch/pidng"
  local site_packages
  site_packages=$(python -c 'import sysconfig; print(sysconfig.get_path("platlib"))')
  mkdir -p "$pkgdir$site_packages"
  mv "$pkgdir/usr/lib/python3/dist-packages/"* "$pkgdir$site_packages/"
  rmdir "$pkgdir/usr/lib/python3/dist-packages" "$pkgdir/usr/lib/python3"
  for wheel in "$srcdir"/simplejpeg-*.whl "$srcdir"/pidng-4.0.9/dist/*.whl; do
    python -m installer --destdir="$pkgdir" "$wheel"
  done
  install -Dm644 "$srcdir/bookshelf/debian/copyright" "$pkgdir/usr/share/licenses/rpd-arch/rp-bookshelf"
  python -m installer --destdir="$pkgdir" "$srcdir/thonny-5.0.1-py3-none-any.whl"
  local thonny="$srcdir/thonny-5.0.1"
  install -Dm644 "$thonny/packaging/linux/org.thonny.Thonny.desktop" \
    "$pkgdir/usr/share/applications/org.thonny.Thonny.desktop"
  install -Dm644 "$thonny/packaging/icons/thonny-128x128.png" \
    "$pkgdir/usr/share/icons/hicolor/128x128/apps/thonny.png"
  install -Dm644 "$thonny/LICENSE.txt" "$pkgdir/usr/share/licenses/rpd-arch/thonny"
  install -d "$pkgdir/usr/share/licenses/$pkgname"
  for name in $(<"$startdir/vendor.list"); do
    license_file="$pkgdir/usr/share/doc/$name/copyright"
    if [[ -f $license_file ]]; then
      install -m644 "$license_file" "$pkgdir/usr/share/licenses/$pkgname/$name"
    fi
  done
}
