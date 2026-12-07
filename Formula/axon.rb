# Rendered by dist/scripts/render.sh during release. Do not edit the copy in the tap by hand.
class Axon < Formula
  desc "Semantic code intelligence for AI agents and humans"
  homepage "https://axon.guerche.digital"
  version "5.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.7.0/axon-aarch64-apple-darwin.tar.gz"
      sha256 "90cedae70b85d2d9b65088f5dfc0d67b6ac3d40064812150be64bd4d1a9e9642"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.7.0/axon-x86_64-apple-darwin.tar.gz"
      sha256 "1866fe4c5a84e02985d45b0b96569838f7adde5aa5a58f22f8bbb651909f3b62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.7.0/axon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a9f7dd0221e826f2cba37560e0c0a4557b1b7bc39ebfb26cba550a406c1faa0"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.7.0/axon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "257bdb7a0832b9daebc1cf36617f172e1f54cb34f85560e93d5abb5e633a01ba"
    end
  end

  def install
    bin.install "axon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axon --version")
  end
end
