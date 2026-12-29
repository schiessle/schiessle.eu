#!/bin/bash
# Updates the web root from the "deploy" branch built by GitHub Actions.
# Runs on the web server (Uberspace) from cron. Silent unless something fails,
# so cron only sends mail on errors.
#
# The git data lives outside the web root (in $GIT_DIR), so no .git folder is
# ever served. Files git doesn't track (e.g. ~/html/_) are left alone.

set -euo pipefail

REPO_URL="${REPO_URL:-https://github.com/schiessle/schiessle.eu.git}"
BRANCH="deploy"
GIT_DIR="$HOME/homepage.git"
WORK_TREE="$HOME/html"

g() { git --git-dir="$GIT_DIR" "$@"; }

# Never let git create the web root itself: on Uberspace ~/html is a symlink
# to /var/www/virtual/$USER/html, set up with the right ownership and
# SELinux context. If it is missing, stop instead of creating a plain folder.
if [ ! -d "$WORK_TREE" ]; then
    echo "update-homepage: $WORK_TREE does not exist, not deploying" >&2
    exit 1
fi

# First run: create the repository outside the web root.
if [ ! -d "$GIT_DIR" ]; then
    git init -q --bare "$GIT_DIR"
    g config core.bare false
    g config core.worktree "$WORK_TREE"
    g remote add origin "$REPO_URL"
fi

g fetch -q --depth 1 origin "$BRANCH"

new=$(g rev-parse FETCH_HEAD)
old=$(g rev-parse -q --verify HEAD || true)
[ "$new" = "$old" ] && exit 0

g reset -q --hard FETCH_HEAD

# Drop old builds so the repository stays small.
g reflog expire --expire=now --all
g gc -q --prune=now
