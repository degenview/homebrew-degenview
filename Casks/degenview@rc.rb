# Written by scripts/bump.sh from the degenview/degenview release v0.6.0-rc.42. Do not edit by hand.
cask "degenview@rc" do
  version "0.6.0-rc.42"
  sha256 "7000bb882ce6fe1a9860fe1ec057bd23d6dd16fba8baa8c1add0aee356e652e6"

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
