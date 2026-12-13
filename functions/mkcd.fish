function mkcd --description 'mkdir -p, then cd into the last directory'
    if test (count $argv) -eq 0
        echo "usage: mkcd <dir> [dir...]" >&2
        return 1
    end
    mkdir -p -- $argv; and cd -- $argv[-1]
end
