#!/bin/sh
cmd=$({
    for dir in $(printf '%s' "$PATH" | tr ':' ' '); do
        [ -d "$dir" ] || continue
        for file in "$dir"/*; do
            [ -f "$file" ] && [ -x "$file" ] || continue
            name=${file##*/}

            case "$name" in
                [!a-zA-Z]*) continue ;;
            esac

            printf '%s\n' "$name"
        done
    done
} | sort -u | fuzzel --dmenu)
$cmd
