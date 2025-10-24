#!/usr/bin/env bash

# Start tmux session in detached mode with zsh
tmux -L 123 new-session -d zsh -f

# Wait a moment for the session to initialize
sleep 1

# Send 'ls' followed by Enter
tmux -L 123 send-keys 'touch "A-개미허리 간다.E01.251009.108-F.mp4" "상어개인4.첫 방송.E01.251014.1080p.H264-ASDFNEWS.mp4"' Enter

tmux -L 123 send-keys "autoload -U compinit; compinit; zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'r:|=*' 'l:|=* r:|=*'; zstyle ':completion:*' special-dirs true" Enter

tmux -L 123 send-keys "rm E01" Tab

# Wait for the command to execute
sleep 0.1

tmux -L 123 send-keys Tab

sleep 0.1


# Capture the pane, show the buffer, and delete the buffer
tmux -L 123 capture-pane
tmux -L 123 show-buffer
tmux -L 123 delete-buffer

# Send Ctrl-D thrice to exit zsh
tmux -L 123 send-keys C-d C-d C-d
