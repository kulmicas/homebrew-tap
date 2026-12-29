class Bleedhix < Formula
  desc "Modal terminal editor with Helix-style keys"
  homepage "https://github.com/kulmicas/bleedhix"
  url "https://github.com/kulmicas/bleedhix/releases/download/v0.1.1/bleedhix-0.1.1-macos-arm64.tar.gz"
  version "0.1.1"
  sha256 "a978e1d19f0342327616b4727e8b3037cef902fc69adb0d9ebb98c2a4c0c4dad"
  license "MPL-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "bx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bx --version")
  end
end
