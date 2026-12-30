# Game Mechanics in dotfiles

The `game-mechanics` skill from [luisMDev's game-mechanics-skill](https://github.com/luisMDev/game-mechanics-skill) is vendored in `agents/game-mechanics-skill/`. Pinned commit `3f9c5f8a4d9d936a051a776af13a133e16a36f74`, retrieved 2026-12-30.

Upstream has no license file. Its README describes the skill as an unofficial transcription of [a post by Gogna](https://x.com/gognaa/status/2137959034422776174) and states that all rights to the original content belong to its author.

The snapshot contains the upstream `SKILL.md` at `skills/game-mechanics/SKILL.md`, copied byte for byte with no local edits.

## Install

After updating your dotfiles checkout, run its normal installer. Both `agents/install.zsh` and `agents/install.ps1` discover this skill alongside the existing personal and vendored skills. They link it into `~/.agents/skills`, `~/.claude/skills`, `~/.cursor/skills`, and `~/.gemini/skills`.

## Refresh

To refresh, replace `skills/game-mechanics/SKILL.md` from a reviewed upstream commit, then update the pinned commit and retrieval date above. Check whether upstream has added a license, and confirm that the skill name does not collide with another skill discovered by either installer.
