#!/bin/bash
if pgrep -x "wf-recorder" > /dev/null; then
    killall -s SIGINT wf-recorder
    notify-send -t 3000 -a "Screen Recording" "Recording stopped and saved to ~/Videos."
else
    mkdir -p ~/Videos
    file=~/Videos/"screenrec-$(date +%Y%m%d-%H%M%S).mp4"
    notify-send -t 2000 -a "Screen Recording" "Recording started..."
    wf-recorder -f "$file" &
fi
