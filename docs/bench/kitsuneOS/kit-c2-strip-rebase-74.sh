#!/usr/bin/env bash
# Kit C2 - kitsuneOS PR #74 (piko/os-registry-about): strip connector placeholder lines,
# commit conventionally, rebase onto origin/main, run the local check set.
# Run from anywhere inside the clone of record (~/Documents/kitsuneOS); the script cds to the toplevel.
# Expected first-pass behavior: stops at cargo fmt --check with FMT_UNCLEAN, leaving .wt-fix
# in place for kit-c3a-fmt-push-74.sh. Nothing is pushed by this script on that path.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
git fetch origin --prune
git worktree prune
rm -rf ./.wt-* 2>/dev/null || true
MAIN=$(git rev-parse origin/main)
echo "main = $MAIN"

BR=piko/os-registry-about
OLD=802b74561d43dfa2b23675ee8f15e629d61f2a98
[ "$(git rev-parse origin/$BR)" = "$OLD" ] || { echo "REMOTE $BR MOVED, STOP"; exit 1; }
git worktree add --detach .wt-fix "origin/$BR"
cd .wt-fix
git checkout -b "$BR-fix"
OFFENDERS=$(grep -rl '^successfully downloaded text file (SHA: ' --include='*.rs' . || true)
echo "offenders: $OFFENDERS"
[ -n "$OFFENDERS" ] || { echo "no placeholder lines found, STOP"; exit 1; }
for f in $OFFENDERS; do tail -n +2 "$f" > "$f.tmp" && mv "$f.tmp" "$f"; done
git add -A
git commit -m "fix(soul): strip connector placeholder lines from pushed sources" -m "⚡ Piko - firmware" -m "KRI-Persona: Piko" -m "Co-authored-by: Piko <piko@kitsune-kits.gitlab>"
FIXED=$(git rev-parse HEAD)
N=$(git diff "$OLD" "$FIXED" | grep -c '^-[^-]' || true)
echo "removed lines vs $OLD: $N"
[ "$N" = "3" ] || { echo "UNEXPECTED DIFF, STOP"; git diff "$OLD" "$FIXED" | head -40; exit 1; }
if ! git rebase "$MAIN"; then
  echo "CONFLICT rebasing $BR onto main, STOP. Resolve, then: git add -A && git rebase --continue"
  echo "then: git push --force-with-lease=refs/heads/$BR:$OLD origin HEAD:refs/heads/$BR"
  exit 1
fi
NEW=$(git rev-parse HEAD)
echo "rebased $BR -> $NEW"
rustup target add thumbv8m.main-none-eabihf
cargo build --release --target thumbv8m.main-none-eabihf
cargo clippy --release --target thumbv8m.main-none-eabihf -- -D warnings
HOST=$(rustc -vV | sed -n 's/^host: //p')
cargo test -p kri-golden --features std --target "$HOST"
cargo fmt --check || { echo "FMT_UNCLEAN: .wt-fix left in place; run kit-c3a-fmt-push-74.sh next"; exit 1; }
git push --force-with-lease=refs/heads/$BR:$OLD origin HEAD:refs/heads/$BR
cd ..
git worktree remove --force .wt-fix
git branch -D "$BR-fix"
echo "DONE #74 -> $NEW (no fmt fix needed)"
