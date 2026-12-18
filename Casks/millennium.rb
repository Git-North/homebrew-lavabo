# Millennium for macOS (Apple silicon) with extra-inject support, built by Git-North/Millennium's
# extra-inject-bundle.yml. Its release job rewrites version and sha256 here (bin/update-cask). Why versioned and
# not :latest as in the old in-repo tap: plain `brew upgrade` then sees new builds without --greedy.
# [Claude Opus 5.5, 2026-12-13]
cask "millennium" do
  version "3.6.3-extra.3f0b1a1"
  sha256 "394cb59cc0d840dca231d0484e7f59231a22c646cd1dd4af9957be6a46ae2941"

  url "https://github.com/Git-North/Millennium/releases/download/latest-build/millennium-#{version}-darwin-arm64.tar.gz"
  name "Millennium"
  desc "Steam client modding framework (build with extra-inject support)"
  homepage "https://github.com/Git-North/Millennium"

  # The release workflow pushes each build here; "latest-build" is not a version tag livecheck could read.
  livecheck do
    skip "Updated by the Millennium release workflow"
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  # The archive holds one version-named folder; run upstream's installer from it. The installer refuses to run
  # while Steam is open, installs the runtime under ~/Library/Application Support/Millennium/runtime and creates
  # "Steam Millennium.app" in /Applications (or ~/Applications).
  installer script: {
    executable: "/bin/sh",
    args:       [
      "-c",
      'd=$(dirname "$1"/*/install_macos.sh) && exec /bin/bash "$d/install_macos.sh" --from-bundle "$d"',
      "--",
      staged_path.to_s,
    ],
  }

  # Clears the quarantine flag on the unpacked bundle before the installer copies from it, so the runtime and
  # "Steam Millennium.app" do not inherit it. Why: the user asked for quarantine removal in the install itself.
  # [Claude Opus 5.5, 2026-12-18]
  preflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{staged_path}}"],
        writable_paths: ["{{staged_path}}"]
  end

  # Removes the wrapper app and the runtime folder only; plugins, themes and config.json stay.
  uninstall script: {
    executable: "/bin/sh",
    args:       [
      "-c",
      'd=$(dirname "$1"/*/install_macos.sh) && exec /bin/bash "$d/install_macos.sh" --from-bundle "$d" --uninstall',
      "--",
      staged_path.to_s,
    ],
  }

  zap trash: "~/Library/Application Support/Millennium"

  caveats <<~EOS
    Quit Steam before installing, upgrading or uninstalling; the installer stops if Steam is running.
    Start Steam through "Steam Millennium.app".
  EOS
end
