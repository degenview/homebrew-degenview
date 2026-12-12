# Written by scripts/bump.sh from the degenview/degenview release v0.6.0-rc.51. Do not edit by hand.
cask "degenview@rc" do
  version "0.6.0-rc.51"
  sha256 "11e303752e5fcaeac45387bbd5fa493cd65f325e60589a7e99731cb5406364a6"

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
