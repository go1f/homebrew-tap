class MonitorluxCli < Formula
  desc "Native Apple Silicon CLI for external monitor brightness, HDR white-point, DDC/CI & KVM"
  homepage "https://github.com/go1f/monitorlux"
  url "https://github.com/go1f/monitorlux/releases/download/v2.1.1/monitorlux-cli-v2.1.1-arm64.tar.gz"
  sha256 "99cdf28aafbb9949f9fd71fc028a6e842747139d79077cbd613d9cbdaa3ffd08"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "monitorlux"
  end

  test do
    assert_match "monitorlux 2.1.1", shell_output("#{bin}/monitorlux --version")
  end
end
