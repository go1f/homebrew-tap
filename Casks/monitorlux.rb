cask "monitorlux" do
  version "2.1.3"
  sha256 "b49df608e6d8a7dc5113cca107ce8be6984af1477cec6b5dc42d1edcbc9331cb"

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
