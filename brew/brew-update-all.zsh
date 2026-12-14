#!/bin/zsh
set -e
set -u
set -o pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"

if ! command -v brew >/dev/null 2>&1; then
  echo "brew command not found"
  exit 127
fi

# Overlapping upgrades (hourly LaunchAgent vs. manual `bubu`) leave half-installed
# kegs behind, so only one run of this script may proceed at a time.
lock_file="${TMPDIR:-/tmp}/dotfiles-brew-update.lock"
zmodload zsh/system
: >>"$lock_file"
if ! zsystem flock -t 0 "$lock_file" 2>/dev/null; then
  echo "Another Homebrew update is running, waiting for it to finish"
  zsystem flock "$lock_file"
fi

echo "Updating Homebrew"
brew update

echo "Upgrading Homebrew packages"
brew upgrade

echo "Homebrew update completed"
