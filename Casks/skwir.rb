# Skwir, a file manager for humans and agents (skwir.org): the Mac app of
# its release, the release's own zip. Written at each release by skwir's
# `just cask <tag>` (tools/package/cask.py), not by hand.
cask "skwir" do
  version "0.10.0"
  sha256 "b5114ac16a083e9c547ea81ff5daa9e34fe145c2f42cc9a9ff8e223d1ce3b01d"

  url "https://github.com/skwir-org/skwir/releases/download/v#{version}/skwir-#{version}-macos-arm64.zip"
  name "Skwir"
  desc "Browse, find and organize your files"
  homepage "https://skwir.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "skwir.app"
  binary "#{appdir}/skwir.app/Contents/MacOS/skwir"
  binary "#{appdir}/skwir.app/Contents/MacOS/skwir", target: "skw"

  zap trash: [
    "~/Library/Application Support/skwir",
    "~/Library/Caches/skwir",
    "~/Library/Preferences/org.skwir.skwir.plist",
    "~/Library/Saved Application State/org.skwir.skwir.savedState",
  ]

  caveats <<~EOS
    skwir is signed ad hoc and not notarized by Apple, so macOS refuses
    its first start. Open it once, then choose Open Anyway beside skwir
    in System Settings > Privacy & Security.

    Homebrew loads this tap's casks once the tap is trusted:
      brew trust skwir-org/tap

    skwir carries skwird, its index of names. A skwird Homebrew
    installs takes the carried one's place, and Homebrew updates it:
      brew install skwir-org/tap/skwird
  EOS
end
