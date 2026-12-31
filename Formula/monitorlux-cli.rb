class MonitorluxCli < Formula
  desc "Native Apple Silicon CLI for external monitor brightness, HDR white-point, DDC/CI & KVM"
  homepage "https://github.com/go1f/monitorlux"
  url "https://github.com/go1f/monitorlux/releases/download/v2.1.3/monitorlux-cli-v2.1.3-arm64.tar.gz"
  sha256 "a5afef6ca2e551269f36e53f93a0237cb81821dd52287bb02c925a28a6318cfb"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "monitorlux"
  end

  test do
    assert_match "monitorlux 2.1.3", shell_output("#{bin}/monitorlux --version")
  end
end
