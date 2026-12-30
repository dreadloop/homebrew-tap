cask "mpv-launcher" do
  version "1.1.3"
  sha256 "847b4ca65151e7311ed371b53f08c7d4025b88e2e7ccaea318d7a31c0f184406"

  url "https://github.com/dreadloop/mpv-launcher/releases/download/v#{version}/mpv-launcher-#{version}-macos-arm64.zip"
  name "mpv Launcher"
  desc "Launcher for the mpv media player"
  homepage "https://github.com/dreadloop/mpv-launcher"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "mpv"
  depends_on macos: :sonoma

  app "mpv Launcher.app"

  uninstall quit: "com.user.mpvlauncher"

  # The player bundle that starts mpv has its own bundle ID, ending in `.player`.
  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.user.mpvlauncher.sfl*",
    "~/Library/Application Support/MPV Launcher Players",
    "~/Library/Application Support/MPV Launcher Recent Links.noindex",
    "~/Library/Application Support/MPV Launcher Recovery Players",
    "~/Library/Preferences/com.user.mpvlauncher.player.plist",
    "~/Library/Preferences/com.user.mpvlauncher.plist",
  ]

  caveats <<~EOS
    mpv Launcher is not notarized by Apple, so macOS may block it the first time you
    open it. If you trust it, go to System Settings > Privacy & Security and
    choose Open Anyway. macOS may ask again after an update.
  EOS
end
