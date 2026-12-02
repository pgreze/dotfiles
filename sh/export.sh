###
### Export configuration
###
# To add a new folder, add it to the case switch in the main loop below.
# All work happens in a subshell so functions, options, and vars never leak
# into the caller's shell. Set DOTFILES to override ~/.my.
(
    [ -n "${ZSH_VERSION:-}" ] && setopt null_glob
    [ -n "${BASH_VERSION:-}" ] && shopt -s nullglob

    # Unique prefix for backup filenames in /tmp. Set once, used by all
    # handlers below (and inside recursive_symlink) via direct reference.
    prefix=$(date +%s)
    os=$(uname)
    dotfiles="${DOTFILES:-$HOME/.my}"
    cd "$dotfiles" || { echo "Cannot cd to $dotfiles" >&2; exit 1; }

    # Symlink $src (path relative to dotfiles/) as $target.
    # Back up any existing target to /tmp first.
    symlink() {
        local src="$PWD/$1" target="$2"
        if [ -L "$target" ] && [ "$(readlink "$target")" = "$src" ]; then
            [ "${EXPORT_VERBOSE:-0}" = "1" ] && echo "Already linked: $target"
            return
        fi
        if [ -e "$target" ] || [ -L "$target" ]; then
            local backup="/tmp/${prefix}-${target##*/}"
            echo "Moving $target to $backup"
            mv "$target" "$backup"
        fi
        echo "$src -> $target"
        ln -s "$src" "$target"
    }

    # Recursively symlink files in $src into $target (creating subdirs as needed).
    # Only listed files are tracked; other files at the target are left alone.
    recursive_symlink() {
        local src="$1" target="$2" f
        [ -d "$target" ] || mkdir -p "$target"
        for f in "$src"/*; do
            if [ -d "$f" ]; then
                recursive_symlink "$f" "$target/${f##*/}"
            elif [ -f "$f" ]; then
                symlink "$f" "$target/${f##*/}"
            fi
        done
    }

    for item in export/*; do
        name="${item##*/}"

        # Files: symlink as ~/.<name>
        if [ -f "$item" ]; then
            symlink "$item" "$HOME/.$name"
            continue
        fi

        # Folders only from here on
        [ -d "$item" ] || continue

        case "$name" in
            # OSX only
            aerospace)  [ "$os" = Darwin ] && recursive_symlink "$item" "$HOME/.config/$name" ;;
            borders)    [ "$os" = Darwin ] && recursive_symlink "$item" "$HOME/.config/$name" ;;
            sketchybar) [ "$os" = Darwin ] && recursive_symlink "$item" "$HOME/.config/$name" ;;
            # All installs
            edamame)    recursive_symlink "$item" "$HOME/.config/$name" ;;
            ghostty)    recursive_symlink "$item" "$HOME/.config/$name" ;;
            herdr)      recursive_symlink "$item" "$HOME/.config/$name" ;;
            helix)      recursive_symlink "$item" "$HOME/.config/$name" ;;
            *)          echo >&2 "ERROR: export/$name is missing a config" ;;
        esac
    done
)
