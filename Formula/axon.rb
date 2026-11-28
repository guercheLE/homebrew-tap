# Rendered by dist/scripts/render.sh during release. Do not edit the copy in the tap by hand.
class Axon < Formula
  desc "Semantic code intelligence for AI agents and humans"
  homepage "https://guerchele.github.io/axon-releases"
  version "5.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.3.0/axon-aarch64-apple-darwin.tar.gz"
      sha256 "fe113159c510b01557e872056a3fe54c5e9a03fb12a1aafd5d82f55480e15e40"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.3.0/axon-x86_64-apple-darwin.tar.gz"
      sha256 "1944753917191baafbc3a7e27f80be0037d6c9193556b2d6bc4080682594a3f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.3.0/axon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e5937120ef01ecba9b68073f3e99d3803e7286fd99553e4c421148370ba4cf9"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.3.0/axon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "203f4a4d324874e6f89084367269e30bc25ea80c4f8eba8e01230b7fa2eedc22"
    end
  end

  def install
    bin.install "axon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axon --version")
  end
end
