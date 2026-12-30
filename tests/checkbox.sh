#!/usr/bin/env bash
# Run with: bash tests/checkbox.sh
cd "$(dirname "$0")/../src" || exit 1
# shellcheck source-path=SCRIPTDIR
# shellcheck source=../src/prompts.sh
source ./prompts.sh

# Feed the widget terminal events without relying on an interactive terminal.
_get_cursor_row() { echo 20; }
_key_input() { local key; IFS= read -r key && printf '%s\n' "$key"; }

options=(zero '@#one#@' two three four five six seven eight nine '@#ten#@' '@#eleven#@')
check() {
    local expected=$1 actual
    shift
    actual=$(printf '%s\n' "$@" enter | checkbox 'Choose:' "${options[@]}" 2>/dev/null)
    if [[ $actual != "$expected" ]]; then
        printf 'Expected <%s>; got <%s>\n' "$expected" "$actual" >&2
        return 1
    fi
}

check '10 11' down space || exit 1
check '10 11 1' down space space || exit 1
check '1 10 11 0' space || exit 1
