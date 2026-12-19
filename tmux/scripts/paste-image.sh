#!/usr/bin/env sh
# Save the copied image and paste its path into pane $1.
# Containers mount this folder read-only at the same path, so don't delete the folder itself.

dir="$HOME/.cache/tmux-pasted-images"
find "$dir" -name '*.png' -mmin +60 -delete

if ! wl-paste --list-types | grep -qx image/png; then
	tmux display-message "No image in the clipboard"
	exit 0
fi

# $$ (this run's process ID) keeps overlapping runs from sharing a file or tmux buffer
img="$dir/$(date +%Y%m%d-%H%M%S)-$$.png"
wl-paste --type image/png > "$img" || exit 1
tmux set-buffer -b "pasted-image-$$" "$img"
tmux paste-buffer -dp -b "pasted-image-$$" -t "$1"
