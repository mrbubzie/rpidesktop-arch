# Raspberry Pi OS Trixie desktop for Arch Linux ARM

Build kit for the 64-bit Raspberry Pi desktop on an existing Arch Linux ARM
installation. It targets a Raspberry Pi 5 with a working Arch kernel and boot
chain. The baseline is the Raspberry Pi OS Debian 13 Trixie desktop released
on December 1, 2026. The signed Raspberry Pi archive snapshot is from December
2 and contains `rpd-wayland-all` 1.42.

## Desktop coverage

| Area | Packages and behavior |
| --- | --- |
| Session | Arch Linux ARM labwc and XWayland, a Raspberry Pi Desktop Wayland session, and Raspberry Pi's Pi Greeter on an Xorg-backed LightDM greeter. |
| Shell | Raspberry Pi's `wf-panel-pi`, GTK 3 PiXtrix theme and icons, Nunito Sans, wallpapers, Pi's PCManFM fork and desktop manager, shutdown dialog, and screenshot utility. |
| Applets | Raspberry Pi's menu, network, audio, eject, power, clock, Bluetooth, battery, CPU, thermal, GPU, task-list and keyboard plugins. Session defaults select a subset of those plugins. |
| Control Centre | RPCC with display, panel, shortcut, menu, printer and About plugins. |
| System | Arch NetworkManager, BlueZ, PipeWire/WirePlumber, GVfs, CUPS, portals, Mesa/V3DV, Broadcom firmware and the Pi Plymouth theme. |
| Applications | Firefox, Chromium, Thonny, VLC, Geany, Pi Imager, Pi Bookshelf, the official beginner's guide, and the earlier desktop utilities. |
| Package tools | Raspberry Pi's updater applet uses `checkupdates` and installs updates through a full `pacman -Syu`. The package browser uses PackageKit ALPM. Recommended Software uses Arch package names. |
| Setup and remote access | An Arch desktop setup wizard for an existing user, a browser chooser, Raspberry Pi Connect with an Arch keyboard-settings adapter, and a first-login account provisioning command. |
| Camera | rpicam-apps 1.15.0 and Raspberry Pi libcamera 0.8.0 built from upstream source. Includes Picamera2 0.3.39, Python libcamera bindings and KMS preview support. The camera stack uses a private library directory to preserve Arch's libcamera ABI for system applications. |

The kit builds Pi Bookshelf and the camera tools from source. It installs Thonny
from its verified universal wheel and repackages signed ARM64 Raspberry Pi
desktop binaries against Arch libraries. Raspberry Pi Connect services are
included for opt-in activation with `rpi-connect on` and `rpi-connect signin`.
Connect and Bookshelf downloads require network access at runtime. The offline installer uses pacman.

| Additional port | Arch behavior |
| --- | --- |
| SD Card Copier | The `piclone` launcher clones and verifies unmounted whole disks of equal byte size and logical sector size. It requires a writable removable, USB, or microSD destination and a typed confirmation. |
| First login | `sudo rpd-provision-user` provisions a standard local account from the console, sets a password and starts the setup wizard at the account's first Raspberry Pi Desktop login. |
| Browser integration | Firefox uses Arch's distribution settings. The Raspberry Pi extensions are included and its distribution configuration is kept for reference. Chromium gets Raspberry Pi bookmarks, a dedicated launcher, and the vendor ARM64 Widevine CDM in Chromium's bundled component directory. |
| Hardware settings | The `raspi-config` launcher configures I²C, SPI, UART, camera and display autodetection, Wi-Fi, and Bluetooth on the mounted Pi firmware partition. It preserves other boot settings and saves a backup. |

The build uses Arch Python 3.14 for the pinned AArch64 SimpleJPEG wheel and Arch’s OpenEXR Python module. Picamera2, its V4L2 bindings, and the Pi distribution files use the signed
Raspberry Pi archive. The camera library, KMS bindings, PiDNG, and camera CLI
are built for the target.

## Using the added components

- Run `rpicam-hello --list-cameras`, or use `python -c 'from picamera2 import Picamera2; print(Picamera2.global_camera_info())'` on a Pi with a supported camera attached.
- For the SD Card Copier, boot from a third drive, connect both cards, and unmount their partitions. Use an equal-size destination. Cloning preserves UUIDs, so disconnect one copy before mounting the other.
- To provision a user, run `sudo rpd-provision-user` from a local console and select the Raspberry Pi Desktop session when signing in. This assumes a bootable Arch system with a root or administrator login.
- To see the tool's boot overrides, run `raspi-config --hardware show`. To set I²C, run `sudo raspi-config --hardware set i2c on`. Use `--boot DIRECTORY` before `show` or `set` if the firmware FAT partition uses a different mount point.
- In Chromium, check `chrome://policy` for the bookmarks and `chrome://components` for Widevine. The packaged CDM depends on Chromium build support and the streaming provider. Protected playback requires an actual provider test.

The Arch adaptations cover the workflows above. The SD Card Copier has no live
root cloning or partition resizing. First-login setup uses an Arch account
provisioning command. Chromium and Firefox use Arch browser builds, and Firefox
keeps its normal insecure-download protection. The hardware tool covers the
listed firmware controls and leaves EEPROM, arbitrary overlays, and
distribution-specific `raspi-config` menus to their usual tools. The additional
software shipped only with the Raspberry Pi OS Full image is outside this
Trixie desktop package set.

## Build with GitHub Actions

1. Extract the source ZIP and put the **contents** of `rpd-arch/` in a GitHub
   repository, including `.github/workflows/build-rpd-aarch64.yml`.
2. Open **Actions**, select **Raspberry Pi Desktop for Arch Linux ARM**, and
   run the workflow. The build uses a native `ubuntu-24.04-arm` runner and an
   Arch Linux ARM container. The default mirror is configurable at dispatch.
3. Download the **rpd-arch-aarch64-offline** artifact. GitHub wraps the tarball
   and its SHA-256 file in an outer ZIP. The tarball contains a pacman repo,
   the desktop package, its Arch package dependency closure, a version
   manifest, checksums and the installer. The check job installs the repository
   without networking and checks shared libraries before publishing.

To build locally on an ARM64 Linux Docker host, run this from the kit directory.

```bash
mkdir output
docker pull --platform linux/arm64 menci/archlinuxarm:base
docker run --rm --platform linux/arm64 \
  -e ARCH_MIRROR=https://ca.us.mirror.archlinuxarm.org \
  -v "$PWD:/kit:ro" -v "$PWD/output:/output" \
  menci/archlinuxarm:base /bin/bash /kit/build-in-container.sh /output
docker run --rm --network none --platform linux/arm64 \
  -v "$PWD:/kit:ro" -v "$PWD/output:/output:ro" \
  menci/archlinuxarm:base /bin/bash /kit/verify-offline.sh /output/rpd-arch-offline
```

## Install offline

Use an Arch Linux ARM aarch64 base matching the bundle's Arch package versions.
The installer checks for version mismatches to avoid mixing rolling-release
snapshots. It uses only the bundled repo. If the machine has stock Arch
PCManFM, pacman reports the conflict because the Raspberry Pi fork supplies the
same executable. Review the transaction before accepting.

```bash
sha256sum -c rpd-arch-aarch64-offline.tar.zst.sha256
tar --zstd -xf rpd-arch-aarch64-offline.tar.zst
cd rpd-arch-offline
sudo ./install-offline.sh
```

Release 29 registers the Wayland session with LightDM using a dedicated search
path. If you used the temporary session registration, disable
`/etc/lightdm/lightdm.conf.d/91-rpd-session-path.conf` after upgrading to test
the packaged entry.

The installer refreshes the MIME and image loader caches and checks that the
LightDM user can decode GTK's fallback SVG before the installer reports success.
If you used the temporary greeter registration while troubleshooting release 27,
remove `/etc/lightdm/lightdm.conf.d/90-rpd-greeter-local.conf` and any active
`/etc/lightdm/lightdm.conf.d/95-rpd-greeter-test.conf` after upgrading so LightDM
uses the packaged Raspberry Pi greeter entry.

If a display manager already offers Wayland sessions, log out and select
**Raspberry Pi Desktop**. To use LightDM on a machine without another active
display manager, enable it and reboot.

```bash
sudo systemctl enable lightdm
sudo systemctl reboot
```

Use the host's existing method for network management. On a base configured
for NetworkManager, enable `NetworkManager.service` if it is disabled. Enable
`bluetooth.service` or `cups.service` if you use Bluetooth or printing.
To test from a local TTY as a normal user with the systemd user session active,
run `rpd-arch-session`.

## Uninstall

Sign out of Raspberry Pi Desktop, then run this from a TTY or over SSH using
the extracted offline bundle or build kit.

```bash
sudo ./uninstall-offline.sh
```

Pacman prompts for confirmation. This removes the `rpd-arch` package and
preserves your home directory and shared dependencies. Add `--remove-unused`
to also remove dependencies that pacman identifies as unused. Review the
transaction before confirming.

## Small screens and desktop upgrades

After installing release 16, reboot once so LightDM starts with the new
greeter configuration. Select **Raspberry Pi Desktop** at sign-in.

The greeter shows the selected account's desktop wallpaper after that account
has started the updated desktop once. The desktop publishes a resized copy
through LightDM's per-user shared data directory, so it can also use private
images without changing permissions on the originals. The login screen crops
the image to fill its display. Accounts with no published wallpaper use the
configured greeter background.

Long application categories page in place when you tap their arrows.
Recommended Software uses Arch's PackageKit backend to report package
repository errors directly.
Use **Preferences → Screens** or `rpcc screens` for labwc outputs. The session
uses kanshi to apply the profiles saved by the Screens page.

On first login after the update, the session raises old PCManFM monitor
profiles with a top margin below 56 pixels. Existing icon positions are preserved.
The desktop, dock and login screen default to Sunrise from the bundled Raspberry
Pi OS Trixie wallpaper collection. On first login the old Coast default path
in existing PCManFM profiles is switched to Sunrise. Other wallpaper paths are
preserved. Browse `/usr/share/rpd-wallpaper` for the rest of the collection.
Both panel menus use the Raspberry Pi emblem with any GTK icon theme.
The default taskbar uses the classic Raspberry Pi application menu.
Long categories have up and down page arrows. The stock taskbar layout switches
back automatically. Custom taskbars can select the classic menu plugin.
Browser, file manager and terminal launchers use the panel's extensionless
desktop IDs. PCManFM opens items with a single click or tap. The upgrade also switches
saved profiles that still have double-click enabled. You can change this in
PCManFM Preferences after signing in. GTK appearance
defaults are applied where the user has no explicit value. To choose the Pi
icons for an existing customized account, run
`gsettings set org.gnome.desktop.interface icon-theme PiXtrix` and sign in
again. For a previously customized panel, select the layout again under
**Control Centre → Defaults** to reapply its widget arrangement.

Raspberry Pi Connect is available from the panel and requires opt-in.
Choose **Turn On Raspberry Pi Connect**, or run `rpi-connect on` and then
`rpi-connect signin` as your desktop user. Use `rpi-connect status` to
check the service after linking your Raspberry Pi ID.

If the volume icon is missing or Volume Control keeps waiting, run
`pactl info` and
`systemctl --user status pipewire.service pipewire-pulse.service wireplumber.service`
in the desktop session. The network, Bluetooth and audio indicators depend on
the corresponding services and hardware being available.

## Keyboard layout

Open **Control Centre → Keyboard → Set Layout**. Select a base layout and sign
out and back in. The picker writes the layout to your user labwc environment
and clears the previous layout variant. Other keyboard environment settings
are preserved.

## System updates

Use **System Updates** in the application menu whenever you want to start a
full Arch upgrade. The blue panel arrow stays visible and opens the update menu at any time.
Its tooltip shows when the update check is running or has found pending packages.
The session uses the LXQt PolicyKit agent for authentication prompts. Use `wfpanelctl updater check` to request an immediate
check. Checking uses a separate package database and requires the configured
Arch repositories to be reachable. Installation opens an interactive terminal
with pacman and uses sudo. The offline desktop bundle itself is updated by
installing a newer build of this kit.

## Verification boundaries

The build checks the signed Trixie package index, every vendor package
hash, pacman dependency resolution, an offline ARM64 install transaction, and
the vendor ELF dynamic library imports and the Picamera2 Python imports. This does not exercise display login,
multimonitor layouts, Wi-Fi, Bluetooth, audio, camera, or graphics acceleration
on a physical Pi. Validate those on your target OS/kernel combination.

Upstream references:

- [Raspberry Pi OS downloads](https://www.raspberrypi.com/software/operating-systems/)
- [Raspberry Pi Desktop package groups](https://github.com/raspberrypi-ui/rpd-metas/blob/master/debian/control)
- [Raspberry Pi signed package archive](https://archive.raspberrypi.com/debian/dists/trixie/)

### Taskbar, dock and on-screen keyboard

Select **Control Centre → Defaults → Taskbar / Dock** for a transparent top
taskbar with status icons on the right, an empty top-left area, and a bottom dock.
This style keeps the desktop icons visible. If your previous installation is already set to
Taskbar / Dock, switch to Taskbar and back once to apply the updated layout.
The separate **Dock** style places the controls in the dock.

Use **Control Centre → Desktop → On-screen keyboard** to select **Enabled
always**, **Touchscreen only** or **Disabled**. Touchscreen detection uses
udev's input device classification when the session starts or the setting
changes. When Squeekboard is running, use its taskbar or dock icon to toggle
visibility manually. The setting applies to the logged-in Wayland desktop.

### Desktop authentication

Fix 19 starts Raspberry Pi's own GTK MATE PolicyKit agent, version
`1.26.1-3+rpt3` from the Raspberry Pi Bookworm archive. The build includes
the agent and translations in private paths to coexist with Arch's
`mate-polkit` package. The agent starts from the labwc session.
Sign out and back in after upgrading to load it. It uses the desktop GTK
theme and controls how eligible account names are displayed.

### Fix 20

**Show Updates** opens a graphical package list with installed and available
versions. **Install Updates** opens the same window and prompts for
confirmation after checking for updates. The graphical installer uses
PolicyKit and a full pacman system upgrade. It shows the transaction log and
offers a restart when the running kernel's package files have been replaced.

The Bluetooth panel action can enable and start Arch's `bluetooth.service`
and unblock and power on the adapter. Firmware overlays are configured
separately and require rebooting to take effect.

The greeter wallpaper follows the shared PCManFM wallpaper or, with separate
wallpapers, the first enabled display. Sign in once after updating to publish
the wallpaper, then sign out to see it on the login screen.

### Fix 21 updater

The build now uses Raspberry Pi OS's `gui-updater` 1.7 source and its
original GTK layout files for Available Updates and installation progress.
The Arch port substitutes `checkupdates` and a full pacman upgrade for the
package backend. The progress bar pulses while pacman runs and the completion
dialog can offer a reboot after a kernel upgrade.

### Fix 22

The offline bundle includes `fakeroot`, which Arch's `checkupdates` needs
at runtime. Both updater launchers use the same update check.

Wallpaper sync uses the same GDK output names and GLib configuration
format as the desktop. It continues when the desktop renderer restarts
and publishes any last saved change at session shutdown.

### Fix 23

Run `sudo raspi-config` locally or over SSH to open the terminal interface
from Raspberry Pi's official raspi-config 20261026+2. The Arch port exposes
SPI, I²C, UART hardware and 1-Wire under **Interface Options**. UART uses
the platform's firmware setting and leaves serial login configuration alone.
The existing `--hardware` commands remain available for camera/display
autodetection and Wi-Fi/Bluetooth firmware settings. Mount the Raspberry Pi
firmware partition before running the menu. Reboot to apply firmware changes.

The desktop's Raspberry Pi Software Configuration entry opens the same tool
in a terminal. The separate Raspberry Pi Desktop Setup wizard is still
available. Debian-specific maintenance and bootloader menus are outside
this port.

### Fix 24

Use `sudo raspi-config` and select **Interface Options**. **Bluetooth
Service** controls Arch's `bluetooth.service` immediately. **Bluetooth
Hardware** and the Wi-Fi, camera and display options edit Raspberry Pi
firmware settings, which take effect after reboot. If Bluetooth is disabled
in firmware, enable the hardware and reboot before starting the service.

Raspberry Pi Software Configuration is the hardware settings launcher in
the applications menu. The Arch setup wizard is hidden from that menu and
is still used when provisioning a new account for first login.

### Fix 25

The applications menu defaults to Raspberry Pi Software Configuration
(`sudo raspi-config`). In **Desktop Setup**, open network, display, audio,
default-browser and software-update tools, or set the system time zone.
The graphical actions launch as the signed-in desktop user.

The old graphical Desktop Setup launcher is hidden by default and does not
open automatically. To show it for your account, select **Desktop Setup →
Setup launcher → Yes**. Select **No** there to hide it again.

The official configuration port also exposes hostname, account password,
time zone, desktop keyboard layout and SSH settings. SSH uses Arch's
`sshd.service`. The existing hardware and Bluetooth options remain in
**Interface Options**.

### Pi-Apps on Arch ARM

Fix 27 adds **Pi-Apps (Arch ARM)** under the applications menu. It uses
a pinned snapshot of Botspot's catalog and artwork for 23 apps mapped to
Arch Linux ARM packages. Use Search to find an app, then Install or Remove
to open a pacman transaction in LXTerminal. Installs perform a full system
upgrade and ask for confirmation in the terminal. Package downloads use the
machine's configured Arch repositories and require network access unless
already cached. The launcher, icons and catalog are included in the offline kit.

The Arch port uses a native GTK front end and pacman. Pi-Apps'
Debian/Ubuntu installer, app recipes and self-updater are outside this port.
