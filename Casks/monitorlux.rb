cask "monitorlux" do
  version "2.0.1"
  sha256 "dcf43384f5638ca61f8014cdf3c0b1dc747e4e2c8f05d0783c126ee6006a7762"

  url "https://github.com/go1f/monitorlux/releases/download/v#{version}/MonitorLux-v#{version}-arm64.zip"
  name "MonitorLux"
  desc "Native Apple Silicon external monitor brightness, HDR white-point, volume & KVM control"
  homepage "https://github.com/go1f/monitorlux"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MonitorLux.app"
  binary "#{appdir}/MonitorLux.app/Contents/Resources/bin/monitorlux", target: "monitorlux"

  uninstall quit:      "io.github.go1f.monitorlux",
            launchctl: "io.github.go1f.monitorlux-display-control"

  zap trash: [
    "~/.config/monitorlux",
    "~/Library/LaunchAgents/io.github.go1f.monitorlux-display-control.plist",
    "~/Library/Preferences/io.github.go1f.monitorlux.plist",
  ]

  caveats <<~EOS
    MonitorLux is open-source (MIT) and ad-hoc signed.
    If macOS warns on first launch, clear the quarantine flag once:
      xattr -cr /Applications/MonitorLux.app

    To enable keyboard brightness (F1/F2) and smart external audio keys (F10/F11/F12),
    grant Accessibility permission in:
      System Settings → Privacy & Security → Accessibility

    Both the macOS app (/Applications/MonitorLux.app) and CLI (`monitorlux`) are installed!
    Try: `monitorlux status --json` or `monitorlux doctor`
  EOS
end
