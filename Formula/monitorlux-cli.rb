class MonitorluxCli < Formula
  desc "Native Apple Silicon CLI for external monitor brightness, HDR white-point, DDC/CI & KVM"
  homepage "https://github.com/go1f/monitorlux"
  url "https://github.com/go1f/monitorlux/releases/download/v2.0.0/monitorlux-cli-v2.0.0-arm64.tar.gz"
  sha256 "b5f107ac3f96fc1006ad59e4398c06ee8b93fd497e241d251c0150c36cefc479"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "monitorlux"
  end

  test do
    assert_match "monitorlux 2.0.0", shell_output("#{bin}/monitorlux --version")
  end
end
