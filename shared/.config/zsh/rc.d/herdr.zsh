if [[ "$HERDR_ENV" != 1 ]]; then
  return
fi

# herdr erases the visible screen on Ctrl+L instead of moving it into scrollback
# like tmux's scroll-on-clear: https://github.com/herdrdev/herdr/discussions/6010
function clear-screen-keep-scrollback() {
  printf '\n%.0s' {1..$LINES}
  zle clear-screen
}

zle -N clear-screen-keep-scrollback
bindkey -M viins '^L' clear-screen-keep-scrollback
bindkey -M vicmd '^L' clear-screen-keep-scrollback
