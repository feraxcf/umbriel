#!/usr/bin/env bash

windowinfo="$(umbriel focused-window --json 2>/dev/null)" || exit 1
app_id="$(jq -r '.app_id // "unknown"' <<< "$windowinfo")"

ret_val="$(notify-send -t 1500 --action='copytext=Copy to clipboard' 'Focused Window Information:' "$app_id")"
case "$ret_val" in
    'copytext') wl-copy "$windowinfo" ;;
esac
