cask "lufspot" do
  version "2.2.0"
  sha256 "33b54e8640301987f56b53520564bd8d8883ce3df672593a760989fa2d569195"

  url "https://github.com/dreadloop/LUFSpot/releases/download/v#{version}/LUFSpot-#{version}-macos-arm64.zip"
  name "LUFSpot"
  desc "MP3 loudness normalizer that does not re-encode"
  homepage "https://github.com/dreadloop/LUFSpot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LUFSpot.app"

  uninstall quit: "com.lufspot.app"

  zap trash: "~/Library/Preferences/com.lufspot.app.plist"

  caveats <<~EOS
    LUFSpot is not notarized by Apple, so macOS may block it the first time you
    open it. If you trust it, go to System Settings > Privacy & Security and
    choose Open Anyway. macOS may ask again after an update.
  EOS
end
