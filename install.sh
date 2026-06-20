#!/bin/bash

if ! command -v tmux &> /dev/null; then
    echo "Warning: tmux is not installed. tmux-init requires tmux."
fi

if ! command -v jq &> /dev/null; then
    echo "Warning: jq is not installed. tmux-init requires jq."
fi

if [[ ! -d ~/.local/bin ]]; then
    mkdir -/.local/bin
fi

cp ./tmux-init ~/.local/bin/
chmod +x ~/.local/bin/tmux-init

if [[ ! -d ~/.config/tmux-init ]]; then
    mkdir -p ~/.config/tmux-init
fi

read -p "Copy config.json to ~/.config/tmux-init/? [y/N] " -r ans
if [[ "$ans" =~ ^[Yy]$ ]]; then
    cp ./config.json ~/.config/tmux-init/
fi
