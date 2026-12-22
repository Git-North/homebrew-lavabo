# Rosetta-ish, Git-North's fork of Proton-ish, from the prototype pre-releases of Git-North/Rosetta-ish. Its release
# workflow rewrites version and sha256 here (bin/update-cask). Modelled on Proton-ish's own cask in
# MagnusPladsen/homebrew-tap, with this fork's bundle id and disk image. [Claude Opus 5.5, 2026-12-13]
cask "rosetta-ish" do
  version "1.0.82-prototype"
  sha256 "d19e0a793d32452e722ce2d672dbebbe54cfdfbcd6fdb3dc729c21ff124612ac"

  url "https://github.com/Git-North/Rosetta-ish/releases/download/v#{version}/Rosetta-ish-#{version}.dmg"
  name "Rosetta-ish"
  desc "Fork of Proton-ish: Steam Play for the Steam client"
  homepage "https://github.com/Git-North/Rosetta-ish"

  # Prototypes are GitHub pre-releases, which livecheck's release strategies skip; the release workflow pushes them.
  livecheck do
    skip "Updated by the Rosetta-ish release workflow"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Rosetta-ish.app"

  # Clears the quarantine flag macOS puts on downloads, so the un-notarized prototype opens without the
  # "cannot be opened" dialog. Why here: Homebrew dropped --no-quarantine, and the user asked for it in the
  # install itself rather than as a caveat to run by hand. [Claude Opus 5.5, 2026-12-18]
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Rosetta-ish.app"],
        writable_paths: ["{{appdir}}/Rosetta-ish.app"]
  end

  uninstall quit: "io.github.git-north.rosetta-ish"

  # Same as Proton-ish's cask: the app's own --remove-everything undoes what it set up, if the app is still there.
  zap early_script: {
        executable: "/bin/test",
        args:       ["-x", "#{staged_path}/Rosetta-ish.app/Contents/MacOS/NotProtonApp"],
      },
      script:       {
        executable: "Rosetta-ish.app/Contents/MacOS/NotProtonApp",
        args:       ["--remove-everything"],
      },
      trash:        [
        "~/Library/Caches/io.github.git-north.rosetta-ish",
        "~/Library/HTTPStorages/io.github.git-north.rosetta-ish",
        "~/Library/HTTPStorages/io.github.git-north.rosetta-ish.binarycookies",
        "~/Library/Preferences/io.github.git-north.rosetta-ish.plist",
        "~/Library/WebKit/io.github.git-north.rosetta-ish",
      ]

  caveats <<~EOS
    Rosetta-ish is a prototype and is not notarized by Apple. The install clears macOS's quarantine flag on it,
    so it opens without the Gatekeeper prompt.
  EOS
end
