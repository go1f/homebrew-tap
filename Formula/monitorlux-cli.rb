class MonitorluxCli < Formula
  desc "Native Apple Silicon CLI for external monitor brightness, HDR white-point, DDC/CI & KVM"
  homepage "https://github.com/go1f/monitorlux"
  url "https://github.com/go1f/monitorlux/releases/download/v2.1.2/monitorlux-cli-v2.1.2-arm64.tar.gz"
  sha256 "6ab3c9d7e00c06b81e7e185a932c05f9ab34c4fe342683cca4969f411dfdd9c3"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "monitorlux"
  end

  test do
    assert_match "monitorlux 2.1.2", shell_output("#{bin}/monitorlux --version")
  end
end
