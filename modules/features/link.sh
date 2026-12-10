#!/bin/sh

: "${XDG_CONFIG_HOME:?XDG_CONFIG_HOME environment variable not set.}"

force=false
remove=false
restore=false

case "$1" in
    --force|-f)
        force=true
        ;;
    --remove|-r)
        remove=true
        ;;
    --restore)
        restore=true
        ;;
    "")
        ;;
    *)
        printf 'Usage: %s [--force|-f|--remove|-r|--restore]\n' "$0" >&2
        exit 1
        ;;
esac

backup_dir="$XDG_CONFIG_HOME/.backup"

mkdir -p "$XDG_CONFIG_HOME" || exit 1

# Restore previously backed-up items.
if [ "$restore" = true ]; then
    [ -d "$backup_dir" ] || exit 0

    for backup in "$backup_dir"/* "$backup_dir"/.[!.]* "$backup_dir"/..?*; do
        [ -e "$backup" ] || [ -L "$backup" ] || continue

        app_name=${backup##*/}
        target="$XDG_CONFIG_HOME/$app_name"

        if [ -e "$target" ] || [ -L "$target" ]; then
            printf 'Cannot restore, target already exists: %s\n' "$target" >&2
            continue
        fi

        mv "$backup" "$target" || exit 1
        printf 'Restored: %s\n' "$target"
    done

    exit 0
fi

for app_dir in ./*/config; do
    [ -d "$app_dir" ] || continue

    app_name=${app_dir%/config}
    app_name=${app_name#./}

    target="$XDG_CONFIG_HOME/$app_name"

    if [ "$remove" = true ]; then
        if [ -L "$target" ]; then
            link_target=$(readlink "$target") || exit 1

            case "$link_target" in
                "$(pwd)/$app_dir")
                    rm "$target" || exit 1
                    printf 'Removed: %s\n' "$target"
                    ;;
            esac
        fi
        continue
    fi

    if [ -e "$target" ] || [ -L "$target" ]; then
        [ "$force" = true ] || continue

        mkdir -p "$backup_dir" || exit 1

        backup="$backup_dir/$app_name"

        if [ -e "$backup" ] || [ -L "$backup" ]; then
            printf 'Backup already exists: %s\n' "$backup" >&2
            exit 1
        fi

        mv "$target" "$backup" || exit 1
        printf 'Backed up: %s\n' "$target"
    fi

    ln -s "$(pwd)/$app_dir" "$target" || exit 1
    printf 'Linked: %s\n' "$target"
done

