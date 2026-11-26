#!/usr/bin/env sh

fd_type=$1
pane_id=$2
pane_pid=$3
script_dir=${XDG_CONFIG_HOME:-$HOME/.config}/tmux/scripts
dir=
can_send=1

# A suffix keeps command substitution from trimming newlines in the path.
pane_path=$(tmux display-message -p -t "$pane_id" '#{pane_current_path}/') || exit 1
pane_path=${pane_path%/}
[ -n "$pane_path" ] || exit 1

nvim_pid=$(pgrep -P "$pane_pid" -x nvim 2>/dev/null | head -1)
if [ -n "$nvim_pid" ]; then
    embed_pid=$(pgrep -P "$nvim_pid" 2>/dev/null | head -1)
    sock="/run/user/$(id -u)/nvim.${embed_pid}.0"
    if [ -S "$sock" ]; then
        dir=$(nvim --server "$sock" --remote-expr '(empty(bufname()) ? "" : expand("%:p:h")) . "/"' 2>/dev/null)
        dir=${dir%/}
        if [ -z "$dir" ] || [ ! -d "$dir" ]; then
            dir=$(nvim --server "$sock" --remote-expr 'getcwd() . "/"' 2>/dev/null)
            dir=${dir%/}
        fi
        mode=$(nvim --server "$sock" --remote-expr 'mode()' 2>/dev/null)
        case "$mode" in
            i*|c*|t*) can_send=1 ;;
            *) can_send=0 ;;
        esac
    fi
fi

picker_path=${dir:-$pane_path}

# Multiple arguments bypass the shell. The trailing slashes keep tmux
# from treating a semicolon at the end of either directory as a separator.
tmux display-popup -E -w 80% -h 60% -t "$pane_id" \
    "$script_dir/nvim-aware-picker-popup.sh" "$fd_type" "$pane_id" "$can_send" "$picker_path/" "$pane_path/"
