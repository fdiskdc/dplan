#!/bin/sh

set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
REPO_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd -P)
SKILL_NAME=dplan

usage() {
    cat <<'EOF'
Usage:
  install.sh --all
  install.sh --codex [--claude] [--cursor] [--force]
  install.sh --dir <skills-directory> [--force]

Options:
  --all       Install into Codex, Claude Code, and Cursor skill directories.
  --codex     Install into ${CODEX_HOME:-$HOME/.codex}/skills.
  --claude    Install into $HOME/.claude/skills.
  --cursor    Install into $HOME/.cursor/skills.
  --dir PATH  Install into a custom skills directory.
  --force     Replace a different existing symlink. Never deletes a directory.
  -h, --help  Show this help.

The installer performs local symlink operations only. It does not access the
network or modify project repositories.
EOF
}

if [ ! -f "$REPO_ROOT/SKILL.md" ]; then
    printf 'error: SKILL.md not found under %s\n' "$REPO_ROOT" >&2
    exit 1
fi

if ! grep -q '^name: dplan$' "$REPO_ROOT/SKILL.md"; then
    printf 'error: %s/SKILL.md does not declare name: dplan\n' "$REPO_ROOT" >&2
    exit 1
fi

install_codex=0
install_claude=0
install_cursor=0
force=0
custom_dirs=

while [ "$#" -gt 0 ]; do
    case "$1" in
        --all)
            install_codex=1
            install_claude=1
            install_cursor=1
            ;;
        --codex)
            install_codex=1
            ;;
        --claude)
            install_claude=1
            ;;
        --cursor)
            install_cursor=1
            ;;
        --dir)
            if [ "$#" -lt 2 ] || [ -z "$2" ]; then
                printf 'error: --dir requires a path\n' >&2
                exit 2
            fi
            if [ -n "$custom_dirs" ]; then
                custom_dirs="$custom_dirs
$2"
            else
                custom_dirs=$2
            fi
            shift
            ;;
        --force)
            force=1
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            printf 'error: unknown option: %s\n' "$1" >&2
            usage >&2
            exit 2
            ;;
    esac
    shift
done

if [ "$install_codex" -eq 0 ] &&
   [ "$install_claude" -eq 0 ] &&
   [ "$install_cursor" -eq 0 ] &&
   [ -z "$custom_dirs" ]; then
    printf 'error: choose at least one installation target\n\n' >&2
    usage >&2
    exit 2
fi

install_link() {
    skills_dir=$1
    destination=$skills_dir/$SKILL_NAME

    mkdir -p "$skills_dir"

    if [ -L "$destination" ]; then
        current=$(readlink "$destination" || true)
        if [ "$current" = "$REPO_ROOT" ]; then
            printf 'already installed: %s -> %s\n' "$destination" "$REPO_ROOT"
            return 0
        fi
        if [ "$force" -ne 1 ]; then
            printf 'error: %s is a symlink to %s; use --force to replace it\n' \
                "$destination" "$current" >&2
            return 1
        fi
        rm -f -- "$destination"
    elif [ -e "$destination" ]; then
        printf 'error: %s already exists and is not a symlink; refusing to replace it\n' \
            "$destination" >&2
        return 1
    fi

    ln -s "$REPO_ROOT" "$destination"
    printf 'installed: %s -> %s\n' "$destination" "$REPO_ROOT"
}

if [ "$install_codex" -eq 1 ]; then
    install_link "${CODEX_HOME:-$HOME/.codex}/skills"
fi

if [ "$install_claude" -eq 1 ]; then
    install_link "$HOME/.claude/skills"
fi

if [ "$install_cursor" -eq 1 ]; then
    install_link "$HOME/.cursor/skills"
fi

if [ -n "$custom_dirs" ]; then
    printf '%s\n' "$custom_dirs" | while IFS= read -r skills_dir; do
        [ -n "$skills_dir" ] && install_link "$skills_dir"
    done
fi

printf '\nRefresh or restart each agent so it discovers the linked skill.\n'
