# Written by scripts/bump.sh from the degenview/degenview release v0.6.0-rc.44. Do not edit by hand.
cask "degenview@rc" do
  version "0.6.0-rc.44"
  sha256 "f7ef15c089dfc43b83f5cf61fb94e1ac42986f151316ad99aa2528bd4d73c3bc"

  url "https://github.com/degenview/degenview/releases/download/v#{version}/DegenView-v#{version}-macos-arm64.zip"
  name "DegenView"
  desc "Market dashboard with charts, Pine scripts and alerts"
  homepage "https://degenview.app/"

  livecheck do
    skip "Written by the bump workflow of the tap from the newest final or release candidate."
  end

  auto_updates true
  conflicts_with cask: "degenview"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DegenView.app"

  uninstall quit: "es.nico.degenview"

  zap trash: [
    "~/Library/Application Support/es.nico.degenview",
    "~/Library/Caches/es.nico.degenview",
    "~/Library/Preferences/es.nico.degenview.plist",
    "~/Library/Saved Application State/es.nico.degenview.savedState",
  ]
end
