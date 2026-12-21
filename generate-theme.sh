#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
theme_name_file="${XDG_CONFIG_HOME:-$HOME/.config}/tinted-theming/theme_name"

if [ -f "$theme_name_file" ]; then
  current_theme=$(cat "$theme_name_file")
  theme_script="${XDG_CONFIG_HOME:-$HOME/.config}/tinted-shell/scripts/base16-$current_theme.sh"

  if [ -f "$theme_script" ]; then
    eval "$(grep '^color' "$theme_script" | grep -E 'color0[0-9]|color1[0-9]|color2[01]')"

    cat > "$CURRENT_DIR/base16-powerline.tmuxtheme" << EOF
set -g status-interval 1
set -g status-style 'fg=#${color21//\//},bg=#${color18//\//}'
set -g status-left-style 'bg=default,fg=default'
set -g status-left-length 150
set -g status-left "#[fg=#${color18//\//},bg=#${color02//\//},bold] #S #[fg=#${color02//\//},bg=#${color19//\//},nobold]#[fg=#${color21//\//},bg=#${color19//\//}] #(whoami) #{?@work,#[fg=#${color19//\//}]#[bg=#${color03//\//}]#[fg=#${color18//\//}]#[bold] WORK #[nobold]#[fg=#${color03//\//}],#[fg=#${color19//\//}]}#[bg=#${color20//\//}]#[fg=#${color15//\//},bg=#${color20//\//}] #I:#P #[fg=#${color20//\//},bg=default,nobold] #{pane_current_command}"
set -g status-right-style 'bg=default,fg=default'
set -g status-right-length 150
set -g status-right "#[fg=#${color06//\//}] #{pane_current_path} #[fg=#${color20//\//},bg=default]#[fg=#${color15//\//},bg=#${color20//\//}] %H:%M:%S #[fg=#${color19//\//},bg=#${color20//\//}]#[fg=#${color21//\//},bg=#${color19//\//}] %d-%b-%y #[fg=#${color06//\//},bg=#${color19//\//}]#[fg=#${color18//\//},bg=#${color06//\//},bold] #H#{?#{e|>=:#{client_width},150},@#($CURRENT_DIR/ip_address.sh),} "
set -g window-status-format " #I:#W#F "
set -g window-status-current-format " #[fg=#${color18//\//},bg=#${color02//\//}] #I:#W#F "
set -g window-status-current-style 'bg=default,fg=default'
set -g window-status-activity-style 'bg=default,fg=default'
set -g window-status-separator ""
set -g status-justify centre
set -g pane-border-style 'bg=default,fg=#${color18//\//}'
set -g pane-active-border-style 'bg=default,fg=#${color04//\//}'
set -g display-panes-color default
set -g display-panes-active-color default
set -g clock-mode-color '#${color04//\//}'
set -g clock-mode-style 12
set -g message-style 'bg=#${color16//\//},fg=#${color18//\//}'
set -g message-command-style 'bg=#${color16//\//},fg=#${color18//\//}'
EOF
  fi
fi
