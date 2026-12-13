#!/usr/bin/env bash
# Runs mkcd against every supported shell found on this machine.
set -u
root=$(cd "$(dirname "$0")/.." && pwd)
fail=0

# Each case: arguments to mkcd, expected directory afterwards (relative to the temp dir).
# The shell-specific runner prints one resolved path per case, then "usage<status>".
expected_rel=("a/b/c" "q" "x" "-dash" "sp ace" "abs")

run() { # name, runner command (receives root and tmp as $1 $2)
    local name=$1; shift
    local tmp; tmp=$(cd "$(mktemp -d)" && pwd -P)
    mkdir -p "$tmp/cdpath/x"
    local want="" rel
    for rel in "${expected_rel[@]}"; do want+="$tmp/$rel"$'\n'; done
    want+="usage1"
    local got; got=$(cd "$tmp" && "$@" "$root" "$tmp" 2>&1)
    if [ "$got" = "$want" ]; then
        echo "ok   $name"
    else
        echo "FAIL $name"; diff <(echo "$want") <(echo "$got") | sed 's/^/  /'; fail=1
    fi
    rm -rf "$tmp"
}

posix='
. "$1/mkcd.sh"; t=$2
mkcd a/b/c && pwd -P; cd "$t"
mkcd p q && pwd -P; cd "$t"
CDPATH="$t/cdpath"; export CDPATH
mkcd x && pwd -P; cd "$t"; unset CDPATH
mkcd -dash && pwd -P; cd "$t"
mkcd "sp ace" && pwd -P; cd "$t"
mkcd "$t/abs" && pwd -P; cd "$t"
mkcd 2>/dev/null; echo "usage$?"
'
for sh in bash zsh dash ksh sh; do
    command -v "$sh" >/dev/null && run "$sh" "$sh" -c "$posix" "$sh"
done

fishs='
source $argv[1]/functions/mkcd.fish; set t $argv[2]
mkcd a/b/c; and pwd -P; cd $t
mkcd p q; and pwd -P; cd $t
set -gx CDPATH $t/cdpath
mkcd x; and pwd -P; cd $t; set -e CDPATH
mkcd -dash; and pwd -P; cd $t
mkcd "sp ace"; and pwd -P; cd $t
mkcd $t/abs; and pwd -P; cd $t
mkcd 2>/dev/null; echo usage$status
'
command -v fish >/dev/null && run fish fish --no-config -c "$fishs"

exit $fail
