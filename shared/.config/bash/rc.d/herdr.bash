if [[ "${HERDR_ENV:-}" != 1 ]]; then
  return
fi

# herdr erases the visible screen on Ctrl+L instead of moving it into scrollback
# like tmux's scroll-on-clear: https://github.com/herdrdev/herdr/discussions/6010
# One newline fewer than LINES because bash erases the prompt line before
# running a bind -x command, so pushing it would leave a blank line.
clear_screen_keep_scrollback() {
  printf '\n%.0s' $(seq "$((LINES - 1))")
  printf '\e[H\e[2J'
}

bind -x '"\C-l": clear_screen_keep_scrollback'
