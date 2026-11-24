# Niri and Noctalia on CachyOS

This is the desktop configuration for my Dell Latitude 5490. The repository paths mirror their locations under my home directory.

- `.config/niri/` contains the compositor setup, monitor layout, keybindings, and autostart entries.
- `.config/noctalia/config.toml` contains the bar, plugin list, lock screen, and screenshot settings.
- `.config/systemd/user/` contains the local services for Noctalia, lyrics, Elephant, and the touchpad shortcut.
- `.config/hypr/hypridle.conf`, `.config/alacritty/`, and `.config/autostart/` capture idle settings, the optional terminal configuration, and application autostart overrides.
- `.local/bin/` and `.local/share/niri-touchpad-screenshot/` hold the Niri helpers and the touchpad permission rule.

## Restore on another installation

Clone the repository to a separate directory. Review the monitor rules and machine-specific paths before copying the configuration. Back up any existing files you plan to replace.

```bash
git clone https://github.com/goatnath/Niri-CachyOS-setup.git ~/dotfiles
cd ~/dotfiles
cp -a .config .local "$HOME/"
mkdir -p "$HOME/Screenshots"
systemctl --user daemon-reload
systemctl --user enable elephant.service niri-touchpad-screenshot.service
niri validate
```

The Niri session starts Noctalia through its user service, which expects a compatible executable at `~/.local/bin/noctalia`. This laptop uses a custom build. Install the Noctalia plugins listed in the config and the applications used by the keybindings separately. The optional `noctalia-lyrics.service` expects the lyrics daemon at `~/Projects/music_widget/spotify_lyrics_daemon.py`. Enable that service after putting the daemon in place.

Monitor output names and modes are in `.config/niri/cfg/display.kdl`. Use `niri msg outputs` to inspect the connected displays. Noctalia state, account settings, and wallpaper images are restored separately.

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
