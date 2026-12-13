# mkcd: mkdir -p, then cd into the last directory.
# Works in bash, zsh, and any POSIX sh. Source this file from your shell rc.

mkcd() {
    if [ "$#" -eq 0 ]; then
        echo "usage: mkcd <dir> [dir...]" >&2
        return 1
    fi
    for __mkcd_dir do :; done
    # Prefix relative paths with ./ so CDPATH can't send us somewhere else.
    case $__mkcd_dir in /*) ;; *) __mkcd_dir=./$__mkcd_dir ;; esac
    mkdir -p -- "$@" && cd -- "$__mkcd_dir"
    set -- "$?"
    unset __mkcd_dir
    return "$1"
}

# Directory completion
if [ -n "${BASH_VERSION:-}" ]; then
    complete -o dirnames mkcd 2>/dev/null
elif [ -n "${ZSH_VERSION:-}" ]; then
    if (( $+functions[compdef] )); then compdef _directories mkcd; fi
fi
