function mkcd --description 'mkdir -p, then cd into the last directory'
    if test (count $argv) -eq 0
        echo "usage: mkcd <dir> [dir...]" >&2
        return 1
    end
    set -l dir $argv[-1]
    # Prefix relative paths with ./ so CDPATH can't send us somewhere else.
    string match -q -- '/*' $dir; or set dir ./$dir
    mkdir -p -- $argv; and cd -- $dir
end
