#!/usr/bin/env bash
# kitsuneOS bench preflight - verify clone, origin, git auth, and main head before running any kit.
# Usage: bash preflight.sh [clone-path]   (default: ~/Documents/kitsuneOS)
set -euo pipefail
CLONE="${1:-$HOME/Documents/kitsuneOS}"
EXPECT_MAIN=14728ffca7c5be2162b4e79aa8dfc163e37a0390   # pinned by the forge 2026-12-25; re-pin per round
[ -d "$CLONE/.git" ] || { echo "CLONE_DARK: $CLONE has no .git"; exit 1; }
URL=$(git -C "$CLONE" remote get-url origin)
echo "clone:  $CLONE"
echo "origin: $URL"
case "$URL" in
  https://github.com/Kitsune-Kits/kitsuneOS.git|git@github.com:Kitsune-Kits/kitsuneOS.git) ;;
  *) echo "ORIGIN_WRONG: $URL"; exit 1 ;;
esac
H=$(GIT_TERMINAL_PROMPT=0 git -C "$CLONE" ls-remote origin HEAD | awk '{print $1}')
echo "ls-remote origin HEAD: $H"
if [ "$H" != "$EXPECT_MAIN" ]; then
  echo "AUTH_OR_HEAD_MISMATCH: expected $EXPECT_MAIN"
  echo "auth fix: credential.helper should be osxkeychain; refresh the keychain entry"
  echo "(GitHub Desktop signed in as echoedvoez + SSO for Kitsune-Kits, or: git credential approve a fresh PAT)"
  exit 1
fi
echo "PREFLIGHT_OK clone=$CLONE main=$H"
