#!/usr/bin/env python3
"""Install the tracked desktop configuration into a fresh home directory."""
import configparser
import os
from pathlib import Path
import pwd
import shutil
import subprocess

repo = Path(__file__).resolve().parents[1]
home = Path.home().resolve()
username = pwd.getpwuid(os.getuid()).pw_name
profile_root = home / ".config/zen"
profile = profile_root / "vedifg2n.Default Profile"
profiles = configparser.ConfigParser(interpolation=None)
profiles.read(profile_root / "profiles.ini")
for group in profiles.sections():
    if group.startswith("Install") and profiles[group].get("Default"):
        profile = profile_root / profiles[group]["Default"]
        break
    if group.startswith("Profile") and profiles[group].get("Default") == "1":
        profile = profile_root / profiles[group]["Path"]

def install(source, target):
    if target.exists() or target.is_symlink():
        print("Keeping existing", target)
        return
    target.parent.mkdir(parents=True, exist_ok=True)
    data = source.read_bytes()
    if b"\0" not in data and source.suffix != ".patch":
        data = data.replace(b"/home/goatnath", os.fsencode(home))
        data = data.replace(b"u:goatnath:r", f"u:{username}:r".encode())
    target.write_bytes(data)
    shutil.copymode(source, target)

paths = subprocess.check_output(
    ["git", "ls-files", "-z", "--", ".config", ".local", "Projects"], cwd=repo
)
for raw in paths.split(b"\0"):
    if not raw:
        continue
    rel = Path(os.fsdecode(raw))
    dest = home / rel
    if rel.parts[:3] == (".config", "zen", "vedifg2n.Default Profile"):
        dest = profile.joinpath(*rel.parts[3:])
    install(repo / rel, dest)

templates = repo / ".local/share/niri-config-restore"
install(templates / "noctalia-settings.toml", home / ".local/state/noctalia/settings.toml")
install(templates / "easyeffectsrc", home / ".config/easyeffects/db/easyeffectsrc")
