cask "mokuku" do
  version "2.4.0"
  sha256 "646461b07297023d4628b54477079cc6de46c87527a9560cb9df470a4bf83953"

  url "https://github.com/go1f/mokuku/releases/download/v#{version}/Mokuku-#{version}-macOS-arm64.zip"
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
