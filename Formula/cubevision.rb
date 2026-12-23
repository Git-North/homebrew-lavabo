# What: the Homebrew formula for cubevision, the tap's first formula. Written by the cubevision packaging session;
# adapted to this tap by [Claude Opus 5.5, 2026-12-18].
# Why: built from source with cargo (no release binary): Homebrew's usual way, needs no signing or notarising and no
# macOS asset in the release, and links against whichever GStreamer and ONNX Runtime the user has. The cost is a
# build of a few minutes on install; a bottle can come later. [Claude Sonnet 5.5, 2026-12-18]
class Cubevision < Formula
  desc "Reads a Rubik's Cube's moves from a camera or a video"
  homepage "https://github.com/Git-North/cubevision"
  # The v0.5.0 tag does not exist yet, so the sha256 is a placeholder and only `--HEAD` installs work. A release sets
  # both the tag in the url and the sha256 with bin/update-cask. [Claude Sonnet 5.5, Claude Opus 5.5, 2026-12-18]
  url "https://github.com/Git-North/cubevision/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  # Its own, the algorithms' (MIT) and the typeface's (OFL), both built into it. [Claude Opus 5.6, 2026-12-23]
  license all_of: ["Apache-2.0", "MIT", "OFL-1.1"]
  head "https://github.com/Git-North/cubevision.git", branch: "main"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  # The one formula that holds every plugin set the app reads with: base, good, bad, ugly and libav; avfvideosrc
  # (cameras), vtdec_hw (hardware HEVC and H.264) and avdec_h265 (software) all come with it.
  # [Claude Sonnet 5.5, 2026-12-18]
  depends_on "gstreamer"
  # Its macOS build is made with CoreML. It has no CUDA, OpenVINO or MIGraphX. [Claude Sonnet 5.5, 2026-12-18]
  depends_on "onnxruntime"

  # What: builds the app, then puts it in libexec behind a small script. Why: the app loads ONNX Runtime at run
  # time (`ort` with `load-dynamic`) and only looks beside its own executable, so the script names Homebrew's
  # library; `${ORT_DYLIB_PATH:-…}` leaves a library the user names in charge. The same for the models' folder:
  # by default the app looks beside the executable, which would be the Cellar (wiped by `brew upgrade`).
  # [Claude Sonnet 5.5, 2026-12-18]
  def install
    system "cargo", "install", *std_cargo_args(path: "crates/cubevision")
    libexec.install bin/"cubevision"
    # What: the notices of what the program holds of others. Why: their licences ask that the notice goes wherever
    # they go, and Homebrew by itself only takes cubevision's LICENSE. One that was moved or renamed stops the
    # installation. The algorithms' only where the sources have them: the main branch did not yet when this was
    # written. [Claude Opus 5.6, 2026-12-23]
    notices = ["crates/cubevision/assets/fonts/OFL.txt"]
    notices << "crates/cube-teach/data/LICENSE-algsets.txt" if (buildpath/"crates/cube-teach").directory?
    (share/"licenses/cubevision").install notices
    ort = formula_opt_lib("onnxruntime")/shared_library("libonnxruntime")
    models = if OS.mac?
      "${HOME}/Library/Application Support/cubevision/models"
    else
      "${XDG_DATA_HOME:-${HOME}/.local/share}/cubevision/models"
    end
    (bin/"cubevision").write <<~SH
      #!/bin/bash
      export ORT_DYLIB_PATH="${ORT_DYLIB_PATH:-#{ort}}"
      export CUBE_MODELS="${CUBE_MODELS:-#{models}}"
      exec "#{libexec}/cubevision" "$@"
    SH
    # Pathname#write leaves the file non-executable. Why: raised by Sourcery on the PR. [Claude Opus 5.5, 2026-12-18]
    chmod 0755, bin/"cubevision"
  end

  def caveats
    <<~EOS
      The models are not part of the package. Download and check them once with:
        cubevision fetch-models
    EOS
  end

  # What: the program starts, and its script names Homebrew's ONNX Runtime. Not tested: reading a video or a
  # camera (needs the models and a camera). [Claude Sonnet 5.5, 2026-12-18]
  test do
    assert_match "cubevision", shell_output("#{bin}/cubevision --help")
    ort = formula_opt_lib("onnxruntime")/shared_library("libonnxruntime")
    # The script must hand the library to ORT_DYLIB_PATH, not only mention it. [Claude Opus 5.5, 2026-12-18]
    assert_match "export ORT_DYLIB_PATH=\"${ORT_DYLIB_PATH:-#{ort}}\"", (bin/"cubevision").read
    assert_path_exists ort
    # The notices are there, each for what the program really holds. [Claude Opus 5.6, 2026-12-23]
    notices = share/"licenses/cubevision"
    assert_match "SIL OPEN FONT LICENSE", (notices/"OFL.txt").read
    algorithms = "Moshe Rosenberg"
    if (libexec/"cubevision").binread.include?(algorithms)
      assert_match algorithms, (notices/"LICENSE-algsets.txt").read
    end
  end
end
