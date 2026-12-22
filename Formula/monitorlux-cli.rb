class MonitorluxCli < Formula
  desc "Native Apple Silicon CLI for external monitor brightness, HDR white-point, DDC/CI & KVM"
  homepage "https://github.com/go1f/monitorlux"
  url "https://github.com/go1f/monitorlux/releases/download/v2.1.0/monitorlux-cli-v2.1.0-arm64.tar.gz"
  sha256 "4dcbda1f5c957909803ff19e7237724dd4c1533c8c6cd906f48d53328c638306"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "monitorlux"
  end

  test do
    assert_match "monitorlux 2.1.0", shell_output("#{bin}/monitorlux --version")
  end
end
