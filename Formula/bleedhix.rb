class Bleedhix < Formula
  desc "Modal terminal editor with Helix-style keys"
  homepage "https://github.com/kulmicas/bleedhix"
  url "https://github.com/kulmicas/bleedhix/releases/download/v0.1.2/bleedhix-0.1.2-macos-arm64.tar.gz"
  version "0.1.2"
  sha256 "853ff797612ec4938fc378894cce3742c25b0005fa10512c5cf6906957695395"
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
