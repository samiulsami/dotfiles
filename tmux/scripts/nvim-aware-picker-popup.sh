#!/usr/bin/env bash

fd_type=$1
pane_id=$2
can_send=$3
picker_path=${4%/}
pane_path=${5%/}

cd -- "$picker_path" || exit 1
printf -v quoted_root '%q' "${picker_path%/}/"

# Quote before fzf so even control characters and non-UTF-8 bytes survive
# selection. Use fixed fzf options so it returns the entire selected record.
IFS= read -r -d '' selected < <(
    fd --type "$fd_type" --hidden --exclude .git --print0 |
        xargs -0 -r bash -c 'printf "%q\0" "$@"' bash |
        FZF_DEFAULT_OPTS='' FZF_DEFAULT_OPTS_FILE='' fzf --read0 --print0 \
            --cycle --tiebreak=length,begin,end --bind=ctrl-y:accept --prompt "$quoted_root"
) || exit 0
[ "$can_send" = 1 ] || exit 0

if [[ "$picker_path" != "$pane_path" ]]; then
    selected=$quoted_root$selected
fi

# tmux consumes one backslash before a trailing semicolon even with -l.
if [[ "$selected" == *';' ]]; then
    selected=${selected%;}'\;'
fi
tmux send-keys -l -t "$pane_id" -- "$selected"
