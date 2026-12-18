#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

main() {
  "$CURRENT_DIR/generate-theme.sh"
  tmux source-file "$CURRENT_DIR/base16-powerline.tmuxtheme"
}

main
