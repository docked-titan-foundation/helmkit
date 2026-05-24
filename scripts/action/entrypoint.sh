#!/bin/sh
# entrypoint.sh

tool="$1"
shift

# GitHub Actions passes inputs.args as a single string when it contains spaces.
# Word-split it into positional parameters before executing the tool.
if [ $# -eq 1 ]; then
    # shellcheck disable=SC2086
    eval set -- $1
fi
exec "$tool" "$@"
