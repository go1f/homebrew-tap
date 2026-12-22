class MonitorluxCli < Formula
  desc "Native Apple Silicon CLI for external monitor brightness, HDR white-point, DDC/CI & KVM"
  homepage "https://github.com/go1f/monitorlux"
  url "https://github.com/go1f/monitorlux/releases/download/v2.0.2/monitorlux-cli-v2.0.2-arm64.tar.gz"
  sha256 "cf015c514b7ea043a17fdfedb906fbf87e1a29ffc29847a827867d9fad5e0a6a"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "monitorlux"
  end

  test do
    assert_match "monitorlux 2.0.2", shell_output("#{bin}/monitorlux --version")
  end
end
