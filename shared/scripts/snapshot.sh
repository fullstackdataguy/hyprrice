#!/usr/bin/env bash
# Record installed packages and commit only that file
cd "$(dirname "$(readlink -f "$0")")/../.." || exit 1
mkdir -p packages
pacman -Qqe > packages/installed.txt || exit 1
git add packages/installed.txt
git diff --cached --quiet -- packages/installed.txt ||
    git commit -m "Update installed apps" -- packages/installed.txt
