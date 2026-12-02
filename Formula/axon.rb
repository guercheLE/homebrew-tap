# Rendered by dist/scripts/render.sh during release. Do not edit the copy in the tap by hand.
class Axon < Formula
  desc "Semantic code intelligence for AI agents and humans"
  homepage "https://guerchele.github.io/axon-releases"
  version "5.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.5.1/axon-aarch64-apple-darwin.tar.gz"
      sha256 "96ef0af2b28ba18590c88d5e1f12deafa98d8a7558f412fdcda1caa1ed5b95fb"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.5.1/axon-x86_64-apple-darwin.tar.gz"
      sha256 "ccf7ae61e2631a28cb18fc89cfb1caa39c97e51dd42a97d34f420057c6719ec2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.5.1/axon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36f2cccbada4f9965ab317a8f7a0c8958a25e8cba086acb808d6b92514fd315e"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.5.1/axon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c881712d54fdfe530ae530ed42d66e1cb7f5036ae17c12b3beb1b66eadbff1a6"
    end
  end

  def install
    bin.install "axon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axon --version")
  end
end
