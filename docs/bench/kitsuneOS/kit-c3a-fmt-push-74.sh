#!/usr/bin/env bash
# Kit C3a - finish + push PR #74 from the .wt-fix worktree left by kit-c2: apply rustfmt,
# commit it as a conventional style commit, re-run the full check set, force-with-lease push.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
git fetch origin --prune
MAIN=$(git rev-parse origin/main)
echo "main = $MAIN"
BR=piko/os-registry-about
OLD=802b74561d43dfa2b23675ee8f15e629d61f2a98
[ "$(git rev-parse origin/$BR)" = "$OLD" ] || { echo "REMOTE $BR MOVED, STOP"; exit 1; }
[ -d .wt-fix ] || { echo "NO .wt-fix worktree; run kit-c2-strip-rebase-74.sh first"; exit 1; }
git -C .wt-fix rev-parse --verify -q refs/heads/piko/os-registry-about-fix >/dev/null || { echo "branch piko/os-registry-about-fix missing in .wt-fix; run kit-c2 first"; exit 1; }
cd .wt-fix
git checkout piko/os-registry-about-fix
cargo fmt
git add -A
if ! git diff --cached --quiet; then
  git commit -m "style(soul): rustfmt the registry and its host binaries" -m "⚡ Piko - firmware" -m "KRI-Persona: Piko" -m "Co-authored-by: Piko <piko@kitsune-kits.gitlab>"
fi
rustup target add thumbv8m.main-none-eabihf
cargo build --release --target thumbv8m.main-none-eabihf
cargo clippy --release --target thumbv8m.main-none-eabihf -- -D warnings
HOST=$(rustc -vV | sed -n 's/^host: //p')
cargo test -p kri-golden --features std --target "$HOST"
cargo fmt --check
NEW=$(git rev-parse HEAD)
git push --force-with-lease=refs/heads/$BR:$OLD origin HEAD:refs/heads/$BR
cd ..
git worktree remove --force .wt-fix
git branch -D piko/os-registry-about-fix
echo "DONE #74 -> $NEW"
