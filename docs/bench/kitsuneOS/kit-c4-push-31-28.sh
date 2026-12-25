#!/usr/bin/env bash
# Kit C4 - rebase + push PRs #31 (piko/native-company-improv) and #28 (piko/iris-arke-preseparation)
# onto origin/main. Each branch: fresh worktree, rebase, rustfmt commit if needed, full check set,
# force-with-lease push pinned to the listed head.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
git fetch origin --prune
git worktree prune
MAIN=$(git rev-parse origin/main)
echo "main = $MAIN"

rebase_push () {
  B=$1
  O=$2
  [ "$(git rev-parse origin/$B)" = "$O" ] || { echo "REMOTE $B MOVED, STOP"; exit 1; }
  rm -rf ".wt-$B"
  git worktree prune
  git worktree add --detach ".wt-$B" "origin/$B"
  cd ".wt-$B"
  git checkout -b "$B-rebased"
  if ! git rebase "$MAIN"; then
    echo "CONFLICT in $B, STOP. Worktree left at .wt-$B"
    echo "resolve, then: git add -A && git rebase --continue"
    echo "then: git push --force-with-lease=refs/heads/$B:$O origin HEAD:refs/heads/$B"
    exit 1
  fi
  cargo fmt
  git add -A
  if ! git diff --cached --quiet; then
    git commit -m "style: rustfmt after rebase onto main" -m "⚡ Piko - firmware" -m "KRI-Persona: Piko" -m "Co-authored-by: Piko <piko@kitsune-kits.gitlab>"
  fi
  rustup target add thumbv8m.main-none-eabihf
  cargo build --release --target thumbv8m.main-none-eabihf
  cargo clippy --release --target thumbv8m.main-none-eabihf -- -D warnings
  HOST=$(rustc -vV | sed -n 's/^host: //p')
  cargo test -p kri-golden --features std --target "$HOST"
  cargo fmt --check
  if command -v mkdocs >/dev/null 2>&1; then mkdocs build --strict; else echo "mkdocs not on PATH; CI docs lane will judge"; fi
  N=$(git rev-parse HEAD)
  git push --force-with-lease=refs/heads/$B:$O origin HEAD:refs/heads/$B
  cd ..
  git worktree remove --force ".wt-$B"
  git branch -D "$B-rebased"
  echo "DONE $B -> $N"
}

rebase_push piko/native-company-improv ebceffe62db87dd952db253628a997a51ef021c3
rebase_push piko/iris-arke-preseparation 329b20fc2023aa1d1ac710bfadb3836c5d251d72
echo "ALL DONE; PRs #31 #28 re-run CI on their new heads."
