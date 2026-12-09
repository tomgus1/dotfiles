#!/bin/sh
# Build ReGreet with the Mac-style login layout. Run as your user (needs cargo),
# then `sudo sh install.sh`. The patch is made against the commit pinned below;
# to move to a newer ReGreet, rebase the patch and update REGREET_COMMIT.
set -eu
cd "$(dirname "$0")"
REGREET_COMMIT=31905846b59885d8348ce83a659a1c6e137c14b3
SRC=../ReGreet
PATCH="$PWD/regreet-mac-layout.patch"

if [ ! -d "$SRC/.git" ]; then
    git clone https://github.com/rharish101/ReGreet.git "$SRC"
fi
cd "$SRC"

if git apply --reverse --check "$PATCH" 2>/dev/null; then
    echo "Patch already applied."
else
    if [ -n "$(git status --porcelain)" ]; then
        echo "$SRC has other local changes; commit or stash them first."; exit 1
    fi
    git fetch -q origin
    git checkout -q -B mac-layout "$REGREET_COMMIT"
    git apply "$PATCH"
    echo "Applied Mac-style layout patch on $REGREET_COMMIT."
fi

cargo build --release
echo "Built $SRC/target/release/regreet - now run: sudo sh install.sh"
