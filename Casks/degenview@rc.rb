# Written by scripts/bump.sh from the degenview/degenview release v0.6.0-rc.61. Do not edit by hand.
cask "degenview@rc" do
  version "0.6.0-rc.61"
  sha256 "d1b292ca6c9f679fad485dd586a969a3e13b7e4b912fb2536c4162c536db6c56"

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
