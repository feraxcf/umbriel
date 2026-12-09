#!/usr/bin/env bash

change() {
    local theme_file="$HOME/.config/umbriel/theme.toml"
    local theme
    theme="$(noctalia msg theme-mode-get)"

    if [[ "$theme" == "dark" ]]; then
        printf '[include]\nfiles = ["themes/mocha.toml"]\n' > "$theme_file"
        exit 0
    fi

    if [[ "$theme" == "light" ]]; then
        printf '[include]\nfiles = ["themes/latte.toml"]\n' > "$theme_file"
        exit 0
    fi
}

change
