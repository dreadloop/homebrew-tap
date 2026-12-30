cask "vauta" do
  version "1.4.3"
  sha256 "757666e0077155d3e27a9818a7bfa2524fbfbee10dc0b9965c585e28b203e00a"

  url "https://github.com/dreadloop/Vauta/releases/download/v#{version}/Vauta_#{version}_aarch64.app.zip"
  name "Vauta"
  desc "Tag editor for MP3, M4A and FLAC files"
  homepage "https://github.com/dreadloop/Vauta"

  # Vauta's release workflow pushes the tag before the release is published.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Vauta.app"

  # No `uninstall quit:`. Vauta only offers to save unsaved edits when it is quit
  # from its own menu, so a quit sent by Homebrew would discard them.

  zap trash: [
    "~/Library/Application Support/com.vauta",
    "~/Library/Caches/com.vauta",
    "~/Library/Preferences/com.vauta.plist",
    "~/Library/WebKit/com.vauta",
  ]

  caveats <<~EOS
    Vauta is not notarized by Apple, so macOS may block it the first time you
    open it. If you trust it, go to System Settings > Privacy & Security and
    choose Open Anyway. On macOS 11 and 12, go to System Preferences > Security &
    Privacy > General instead. macOS may ask again after an update.

    Quit Vauta before you upgrade or uninstall it.
  EOS
end
