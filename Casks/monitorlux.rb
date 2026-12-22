cask "monitorlux" do
  version "2.0.0"
  sha256 "f7672dd0b36ec4282e80bbd732c6b39de7815776fe3222b4dae16a1a03346c36"

  url "https://github.com/go1f/monitorlux/releases/download/v#{version}/MonitorLux-v#{version}-arm64.zip"
  name "MonitorLux"
  desc "Native Apple Silicon external monitor brightness, HDR white-point, volume & KVM control"
  homepage "https://github.com/go1f/monitorlux"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "MonitorLux.app"
  binary "#{appdir}/MonitorLux.app/Contents/Resources/bin/monitorlux", target: "monitorlux"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/MonitorLux.app"],
                   must_succeed: false,
                   sudo:         false
  end

  uninstall quit:      "io.github.go1f.monitorlux",
            launchctl: "io.github.go1f.monitorlux-display-control"

  zap trash: [
    "~/.config/monitorlux",
    "~/Library/LaunchAgents/io.github.go1f.monitorlux-display-control.plist",
    "~/Library/Preferences/io.github.go1f.monitorlux.plist",
  ]

  caveats <<~EOS
    MonitorLux is open-source (MIT) and ad-hoc signed.
    To enable keyboard brightness (F1/F2) and smart external audio keys (F10/F11/F12),
    grant Accessibility permission in:
      System Settings → Privacy & Security → Accessibility

    Both the macOS app (/Applications/MonitorLux.app) and CLI (`monitorlux`) are installed!
    Try: `monitorlux status --json` or `monitorlux doctor`
  EOS
end
