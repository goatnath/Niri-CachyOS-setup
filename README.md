# Niri and Noctalia on CachyOS

This is the desktop configuration for my Dell Latitude 5490. The repository paths mirror their locations under my home directory.

- `.config/niri/` contains the compositor setup, monitor layout, keybindings, and autostart entries.
- `.config/noctalia/config.toml` contains the bar, plugin list, lock screen, and screenshot settings.
- `.config/systemd/user/` contains the local services for Noctalia, lyrics, Elephant, and the touchpad shortcut.
- `.config/hypr/hypridle.conf`, `.config/alacritty/`, and `.config/autostart/` capture idle settings, the optional terminal configuration, and application autostart overrides.
- `.local/bin/` and `.local/share/niri-touchpad-screenshot/` hold the Niri helpers and the touchpad permission rule.

## Restore on another installation

Use a CachyOS or Arch installation with Niri, a graphical user session, and the applications you want to use. Install Git, Python, Ghostty, Fastfetch, Fish, Qalculate! (GTK), KDE Connect, and the Qt 6 and Kirigami runtime packages. The Fish setup sources the CachyOS Fish configuration and uses eza, bat, fzf, and zoxide. The clipboard shortcuts use wl-clipboard and cliphist. The Quickdeck helpers use Python GObject; PDF actions use zenity for dialogs and Poppler’s pdfseparate and pdfunite.

Clone into a separate directory. For Zen customizations, start Zen once to create its profile, then close it. Run the restore script from a terminal:

```bash
git clone https://github.com/goatnath/Niri-CachyOS-setup.git ~/dotfiles
cd ~/dotfiles
python3 tools/restore.py
mkdir -p ~/Screenshots
niri validate
ghostty +validate-config
```

The script copies tracked configuration and scripts, substitutes your home directory, and keeps existing files. On an existing setup, compare the reported files before merging your changes. It also installs the Noctalia and Easy Effects preferences. Select local audio devices and reconnect calendar accounts after restore. Keep `~/.local/bin` ahead of `/usr/bin` in the Niri session PATH. Edit the output and touchpad settings for your hardware. The wallpaper is [Wallhaven 47152y](https://wallhaven.cc/w/47152y); save it as `~/Pictures/Wallpapers/wallhaven-47152y.png`.

### Focus timer

Choose **Focus** in the Noctalia launcher to open `~/Documents/Focus notes.txt` and start the Pomodoro Timer widget. The widget uses its configured work duration and shows the countdown in Noctalia. Install and enable the `thepunkoff/pomodoro` plugin before using this action.

### Build the matching Noctalia shell

The source revision below includes the launcher, adaptive media title, tray and lock-screen changes. Install the Arch dependencies listed in its `BUILDING.md`, plus Ninja. Build from a new checkout:

```bash
git clone https://github.com/goatnath/noctalia.git ~/src/noctalia-desktop
cd ~/src/noctalia-desktop
git checkout --detach 79466ba8710d8cc0764bdb34b56e223711d60872
meson setup build --buildtype=release -Dcpp_std=c++23 --prefix="$HOME/.local"
meson compile -C build noctalia
install -Dm755 build/noctalia ~/.local/bin/noctalia
mkdir -p ~/.local/share/noctalia/assets
cp -a assets/. ~/.local/share/noctalia/assets/
systemctl --user daemon-reload
systemctl --user restart noctalia.service
```

Install the plugins named in `.config/noctalia/config.toml` through Noctalia's plugin manager.

For synced lyrics, install `playerctl` and the Python dependency. If `/usr/bin/python3 -c 'import syncedlyrics'` succeeds, enable the supplied unit directly. On a fresh Arch account, use this virtual environment and user-service override:

```bash
python3 -m venv ~/.local/share/noctalia-lyrics-venv
~/.local/share/noctalia-lyrics-venv/bin/pip install syncedlyrics
mkdir -p ~/.config/systemd/user/noctalia-lyrics.service.d
cat > ~/.config/systemd/user/noctalia-lyrics.service.d/python.conf <<'UNIT'
[Service]
ExecStart=
ExecStart=%h/.local/share/noctalia-lyrics-venv/bin/python %h/Projects/music_widget/spotify_lyrics_daemon.py
UNIT
systemctl --user daemon-reload
systemctl --user enable --now noctalia-lyrics.service
```

The daemon writes `~/.cache/noctalia/lyrics/current.json` even while the player is idle. The touchpad screenshot service has separate hardware-specific permissions described below.

### Build the KDE Connect device view

The device page puts connection and battery status above **Share File** and **Send Clipboard**. Buttons appear when the paired device offers the corresponding plugin. The packaged KDE Connect daemon and plugins provide pairing and transport.

Use KDE Connect **26.08.3**, Git, CMake, Ninja, a C++ compiler, Qt 6 Quick/Quick Controls/Widgets, and the matching KF6 development files (CoreAddons, I18n, ColorScheme, Crash, ItemModels, DBusAddons and WindowSystem). On Arch these headers ship in the library packages. From a fresh KDE source checkout:

```bash
git clone --depth 1 --branch v26.08.3 https://github.com/KDE/kdeconnect-kde.git ~/src/kdeconnect-26.08.3
cd ~/src/kdeconnect-26.08.3
git apply ~/.local/share/kdeconnect-appearance/device-page.patch
cmake -S ~/.local/share/kdeconnect-appearance/build -B build-device -G Ninja \
  -DKDECONNECT_SOURCE="$PWD" -DCMAKE_BUILD_TYPE=Release
cmake --build build-device
install -Dm755 build-device/kdeconnect-app ~/.local/libexec/kdeconnect-app-violet
```

Close any existing KDE Connect **window**, then use **Mod+K** or its launcher entry. Select a reachable paired device. To return to the packaged interface, move `~/.local/libexec/kdeconnect-app-violet` aside and reopen the window. When upgrading KDE Connect, recheck the patch against the new frontend and rebuild.

### Check the launcher and playback

- **Mod+Space**, then `/calc` and **Enter**, opens Qalculate!. Entering `/calc 2+2` displays `4`; **Enter** copies it.
- Open **Categories** to find Quickdeck actions under **Files**, **Music**, and **Tools**.
- The playback button sits before the track title. Click it to toggle playback or scroll to skip tracks. The title uses up to 24% of the horizontal bar, capped at the configured maximum. Clicking the title still opens lyrics.

## Screenshots and recording

| Shortcut | Action |
| --- | --- |
| `PrtScr` | Select a region in Noctalia and copy it to the clipboard |
| `Ctrl+PrtScr` or `Mod+PrtScr` | Open Noctalia's annotation editor and use **Copy** to export |
| `Mod+Shift+PrtScr` | Select a region in Niri and save it to `~/Screenshots` |
| Three-finger double tap | Open Niri's screenshot picker |
| `Mod+Shift+R` | Toggle the Noctalia screen recorder |

Run the touchpad activation helper once in a Niri session to install the permission rule and start the listener.

```bash
~/.local/share/niri-touchpad-screenshot/activate
```

The helper and rule use this laptop's touchpad device and account name. Adjust the device path and username before using them on another machine. The listener starts automatically with the graphical session once enabled.

## Update the bare checkout

My working checkout uses `~/.dotfiles` as the Git directory and my home directory as the work tree. Stage only the individual desktop files you intend to commit.

```bash
git --git-dir="$HOME/.dotfiles" --work-tree="$HOME" status --short --untracked-files=no
```
