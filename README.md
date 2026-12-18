# Git-North Homebrew tap

One tap for Git-North's macOS projects.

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

## Moving from the old Millennium tap

```sh
brew uninstall --cask git-north/millennium/millennium
brew untap git-north/millennium
brew tap git-north/lavabo
brew trust git-north/lavabo
brew install --cask git-north/lavabo/millennium
```

Uninstalling keeps plugins, themes and config.
