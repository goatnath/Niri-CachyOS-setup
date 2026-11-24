#!/bin/bash
# Toggle Spotify window visibility.
# - If spotify-tray-wayland is not running, start it + Spotify.
# - If running and window exists, focus it.
# - If running but no window, launch Spotify again.


# Check if Spotify has a window
SPOTIFY_WIN=$(niri msg --json windows 2>/dev/null | jq -r '.[] | select(.app_id == "spotify") | .id' | head -1)

if [ -n "$SPOTIFY_WIN" ]; then
    # Window exists — focus it
    niri msg action focus-window --id "$SPOTIFY_WIN"
else
    # No window — launch Spotify
    setsid spotify-launcher &>/dev/null &
fi
