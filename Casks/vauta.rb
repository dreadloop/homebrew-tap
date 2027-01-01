cask "vauta" do
  version "1.4.6"
  sha256 "acb9d4f9f4d02fcac1632279e92c1ea6a963e017bf522d92f6e0355216e566c8"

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

  # Needs Vauta 1.4.4 or later. Earlier versions discard unsaved edits when
  # another app quits them.
  uninstall quit: "com.vauta"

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

    Save your edits before you upgrade or uninstall Vauta. Homebrew quits it
    first, but replaces or removes it anyway if unsaved edits keep it open.
  EOS
end
