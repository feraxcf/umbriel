#!/usr/bin/env bash

toggle() {
    local dir="$HOME/.config/umbriel/scripts/.config"
    [[ -d "$dir" ]] || mkdir -p "$dir"

    local current
    current=$(brightnessctl g -P)

    [[ $current -eq 0 ]] && noctalia msg dpms-off || noctalia msg dpms-on
}

# toggle
