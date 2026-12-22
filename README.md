# Lavabo

Git-North's packages: a Homebrew tap for macOS (`Casks/`, `Formula/`) and a Scoop bucket for Windows (`bucket/`).

## Homebrew

```sh
brew tap git-north/lavabo
brew trust git-north/lavabo
```

| Cask | Project | Install |
| --- | --- | --- |
| `millennium` | [Millennium](https://github.com/Git-North/Millennium), Steam client modding with extra-inject support | `brew install --cask git-north/lavabo/millennium` |
| `rosetta-ish` | [Rosetta-ish](https://github.com/Git-North/Rosetta-ish), a prototype fork of Proton-ish | `brew install --cask git-north/lavabo/rosetta-ish` |

Update with `brew upgrade --cask`. Quit Steam before installing, upgrading or removing Millennium.

## How casks are updated

Each project's release workflow clones this tap and runs `bin/update-cask <cask> <version> <sha256>`, which sets the
new version and checksum, commits and pushes. The workflows push with a token from a GitHub App
that has **Contents: read and write** and is installed on `Git-North/homebrew-lavabo` only. Each project needs the app's
client ID as the repository variable `TAP_APP_CLIENT_ID` and its private key as the secret `TAP_APP_PRIVATE_KEY`.
Without them, a release still publishes and the workflow skips the tap with a warning.

## Scoop

```powershell
scoop bucket add lavabo https://github.com/Git-North/homebrew-lavabo
```

Then `scoop install lavabo/<app>`. The bucket has no apps yet; cubevision is the first planned.

## Tapped as git-north/tap before the rename

This repo used to be `Git-North/homebrew-tap`. A tap made then keeps working with nothing to do: GitHub redirects the
old name, so `brew update` and `brew upgrade` still reach this repo. New installs use `git-north/lavabo`.

## Moving from the old Millennium tap

```sh
brew uninstall --cask git-north/millennium/millennium
brew untap git-north/millennium
brew tap git-north/lavabo
brew trust git-north/lavabo
brew install --cask git-north/lavabo/millennium
```

Uninstalling keeps plugins, themes and config.
