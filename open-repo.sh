#!/usr/bin/env bash
set -e
url=$(git remote get-url origin)
case "$url" in
    git@*:* )
        url=$(sed -E 's#^git@([^:]+):#https://\1/#' <<< "$url")
        ;;
esac
xdg-open "$url" >/dev/null 2>&1 &