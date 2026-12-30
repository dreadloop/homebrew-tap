cask "lufspot" do
  version "2.1.0"
  sha256 "3d797ea18601abeaa03271eaea4898ed555a0a4cab1d0c03dd0c0ada0608f1d4"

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
