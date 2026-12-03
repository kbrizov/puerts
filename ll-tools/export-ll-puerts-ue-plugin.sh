#!/usr/bin/env bash
# Exports unreal/Puerts to its own repository, lunarlizardai/ll-puerts-ue-plugin, as a version.
#
# An export is one commit on top of that repository's main: its content is unreal/Puerts exactly as
# it is on the fork's master, its message names the version and the fork's commit, and the version's
# tag points at it. The commits already there stay as they are. The history of each change is the
# fork's: nothing is committed to ll-puerts-ue-plugin by any other means.
#
# Usage, from any folder, on the fork's master:   ll-tools/export-ll-puerts-ue-plugin.sh <version>
# The version is the tag, e.g. 1.0.5-ll.3, and unreal/Puerts/CHANGELOG.md must have its entry.
#
# A rehearsal: LL_PUERTS_EXPORT_TARGET names another repository to export to, a local bare clone
# of ll-puerts-ue-plugin for one.
set -euo pipefail

TARGET="${LL_PUERTS_EXPORT_TARGET:-git@github.com:LunarLizardAI/ll-puerts-ue-plugin.git}"
PLUGIN_DIR="unreal/Puerts"
CHANGELOG="$PLUGIN_DIR/CHANGELOG.md"

fail() {
    echo "ERROR: $1" >&2
    exit 1
}

[ $# -eq 1 ] || fail "usage: $0 <version>, e.g. 1.0.5-ll.3"
VERSION="$1"
git check-ref-format "refs/tags/$VERSION" || fail "'$VERSION' cannot be a tag"

cd "$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"

[ "$(git branch --show-current)" = "master" ] || fail "run this on master"
[ -z "$(git status --porcelain)" ] || fail "the working tree is not clean"

SOURCE_COMMIT="$(git rev-parse HEAD)"
SOURCE_SHORT="$(git rev-parse --short HEAD)"

PUSHED_COMMIT="$(git ls-remote origin refs/heads/master | cut -f1)"
[ "$PUSHED_COMMIT" = "$SOURCE_COMMIT" ] || fail "master ($SOURCE_SHORT) is not what origin has: push it first"

grep -qF "## $VERSION " "$CHANGELOG" || fail "$CHANGELOG has no entry for $VERSION"

EXISTING_TAG="$(git ls-remote "$TARGET" "refs/tags/$VERSION")"
[ -z "$EXISTING_TAG" ] || fail "the tag $VERSION is already there"

git fetch --quiet --no-tags "$TARGET" refs/heads/main
PREVIOUS_COMMIT="$(git rev-parse FETCH_HEAD)"

PLUGIN_TREE="$(git rev-parse "$SOURCE_COMMIT:$PLUGIN_DIR")"
PREVIOUS_TREE="$(git rev-parse "$PREVIOUS_COMMIT^{tree}")"
[ "$PLUGIN_TREE" != "$PREVIOUS_TREE" ] || fail "$PLUGIN_DIR is what was exported last: nothing to export"

MESSAGE="ll-puerts-ue-plugin $VERSION, exported from kbrizov/puerts $SOURCE_SHORT"
EXPORT_COMMIT="$(git commit-tree "$PLUGIN_TREE" -p "$PREVIOUS_COMMIT" -m "$MESSAGE")"
EXPORT_TAG="$(printf 'object %s\ntype commit\ntag %s\ntagger %s\n\n%s\n' \
    "$EXPORT_COMMIT" "$VERSION" "$(git var GIT_COMMITTER_IDENT)" "$MESSAGE" | git mktag)"

echo "Exporting $PLUGIN_DIR of $SOURCE_SHORT as $VERSION, on top of $(git rev-parse --short "$PREVIOUS_COMMIT") ..."

# One push for the commit and its tag, so that neither arrives without the other. It is a plain
# push: it is refused if main is no longer where it was fetched above.
git push --atomic "$TARGET" "$EXPORT_COMMIT:refs/heads/main" "$EXPORT_TAG:refs/tags/$VERSION"

echo "Done: main and the tag $VERSION are at $(git rev-parse --short "$EXPORT_COMMIT")."
