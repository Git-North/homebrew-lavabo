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

| Formula | Project | Install |
| --- | --- | --- |
| `cubevision` | [cubevision](https://github.com/Git-North/cubevision), reads a Rubik's Cube's moves from a camera or a video | `brew install --HEAD git-north/lavabo/cubevision` until its first release, then `brew install git-north/lavabo/cubevision` |

Update casks with `brew upgrade --cask` and formulas with `brew upgrade`. Quit Steam before installing, upgrading or removing Millennium.

## How casks are updated

Each project's release workflow clones this tap and runs `bin/update-cask <cask> <version> <sha256>`, which sets the
new version and checksum, commits and pushes. The workflows need a repository secret `TAP_TOKEN`: a fine-grained
personal access token with **Contents: read and write** on `Git-North/homebrew-lavabo` only. Without it, a release still
publishes and the workflow skips the tap with a warning.

## Moving from the old Millennium tap

```sh
brew uninstall --cask git-north/millennium/millennium
brew untap git-north/millennium
brew tap git-north/lavabo
brew trust git-north/lavabo
brew install --cask git-north/lavabo/millennium
```

Uninstalling keeps plugins, themes and config.
