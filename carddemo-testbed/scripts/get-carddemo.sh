#!/usr/bin/env bash
# Clone AWS CardDemo (Apache 2.0) into vendor/carddemo at a pinned commit,
# so every vendor is tested on exactly the same code.
set -euo pipefail

REPO="https://github.com/aws-samples/aws-mainframe-modernization-carddemo.git"
COMMIT="59cc6c2fd7ebd7ef7925cad552a01a4b8b6e4d5e"   # 2025-10-16
DEST="$(cd "$(dirname "$0")/.." && pwd)/vendor/carddemo"

if [ -d "$DEST/.git" ]; then
  echo "CardDemo already in $DEST"
else
  git clone "$REPO" "$DEST"
fi

cd "$DEST"
git fetch --quiet origin
git checkout --quiet "$COMMIT"
echo "CardDemo checked out at $(git rev-parse --short HEAD) in $DEST"
