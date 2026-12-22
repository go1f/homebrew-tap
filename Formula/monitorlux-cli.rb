class MonitorluxCli < Formula
  desc "Native Apple Silicon CLI for external monitor brightness, HDR white-point, DDC/CI & KVM"
  homepage "https://github.com/go1f/monitorlux"
  url "https://github.com/go1f/monitorlux/releases/download/v2.0.1/monitorlux-cli-v2.0.1-arm64.tar.gz"
  sha256 "7080d580650c26cab0a000904cb5f9266be280d0b1f186a827b1c0efd76ea47b"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "monitorlux"
  end

  test do
    assert_match "monitorlux 2.0.1", shell_output("#{bin}/monitorlux --version")
  end
end
