cask "mokuku" do
  version "2.7.1"
  sha256 "600dfd975efe7b96835b4a444541782c29f6f6cf9ae0d1ef9a16ab210e5d3bf6"

  url "https://github.com/go1f/mokuku/releases/download/v#{version}/Mokuku-#{version}-macOS-arm64.dmg"
  name "Mokuku"
  desc "Hand-drawn macOS desktop companion for posture awareness and task thread recall"
  homepage "https://github.com/go1f/mokuku"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mokuku.app"
  binary "#{appdir}/Mokuku.app/Contents/Resources/bin/mokuku-chronicle"

  uninstall quit: "com.kojyufu.mokuku"

  zap trash: [
    "~/Library/Application Support/Mokuku",
    "~/Library/Caches/com.kojyufu.mokuku",
    "~/Library/Preferences/com.kojyufu.mokuku.plist",
  ]

  caveats <<~EOS
    Mokuku is self-signed locally rather than Apple-notarized.
    If macOS warns on first launch, clear the quarantine flag once:
      xattr -cr /Applications/Mokuku.app

    Grant Camera permission to enable posture awareness and Accessibility
    permission if you want window-title-based task thread recall.
    Both the macOS app and the read-only AI CLI (mokuku-chronicle) are installed.
    Try:
      mokuku-chronicle stats --json
    Future updates are supported directly inside Mokuku Settings -> Updates.
  EOS
end
