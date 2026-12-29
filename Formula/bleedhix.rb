class Bleedhix < Formula
  desc "Modal terminal editor with Helix-style keys"
  homepage "https://github.com/kulmicas/bleedhix"
  url "https://github.com/kulmicas/bleedhix/releases/download/v0.1.0/bleedhix-0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "a90342160cccdced87552305d285cc068a77f57296cd69b6d475dbd931e2f283"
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
