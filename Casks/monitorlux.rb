cask "monitorlux" do
  version "2.1.2"
  sha256 "36838543cadb70ba0dfbfd569e05c66d5166449f2dda9ea2430f44436705f7eb"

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

    To unlock native macOS volume HUD, Control Center slider & F10/F11/F12
    WITHOUT granting Accessibility / System Protection Override, click "Enable"
    in MonitorLux or run:
      monitorlux audio-driver install

    Both the macOS app (/Applications/MonitorLux.app) and CLI (`monitorlux`) are installed!
    Try: `monitorlux status --json` or `monitorlux doctor`
  EOS
end
