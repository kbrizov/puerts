#!/usr/bin/env bash
# Exports unreal/Puerts as its own repository, lunarlizardai/ll-puerts-ue-plugin.
#
# `git subtree split` rewrites the fork's history down to the plugin folder. It is deterministic
# for the same input commits, so re-running it after the fork moved yields the previous commits
# plus the new ones, and the push fast-forwards. That holds only while nothing is committed to
# ll-puerts-ue-plugin directly and the fork's master is never amended or rebased.
#
# Usage, from any folder, on the fork's master:   ll-tools/export-ll-puerts-ue-plugin.sh [tag]
# With a tag argument, the exported tip is also tagged on ll-puerts-ue-plugin (e.g. 1.0.5-ll.2).
set -euo pipefail

TARGET="git@github.com:LunarLizardAI/ll-puerts-ue-plugin.git"
cd "$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"

[ "$(git branch --show-current)" = "master" ] || { echo "ERROR: run this on master" >&2; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "ERROR: the working tree is not clean" >&2; exit 1; }

echo "Splitting unreal/Puerts from $(git rev-parse --short HEAD) ..."
git branch -D ll-export >/dev/null 2>&1 || true
git subtree split --prefix=unreal/Puerts -b ll-export >/dev/null
echo "Exported tip: $(git rev-parse --short ll-export)"

# A plain push refuses anything that is not a fast-forward, which is the safety net.
git push "$TARGET" ll-export:main
if [ $# -ge 1 ]; then
    git tag -a "$1" -m "ll-puerts-ue-plugin $1, exported from kbrizov/puerts $(git rev-parse --short HEAD)" ll-export
    git push "$TARGET" "refs/tags/$1"
    echo "Tagged $1"
fi
git branch -D ll-export >/dev/null
echo "Done."
