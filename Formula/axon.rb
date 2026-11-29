# Rendered by dist/scripts/render.sh during release. Do not edit the copy in the tap by hand.
class Axon < Formula
  desc "Semantic code intelligence for AI agents and humans"
  homepage "https://guerchele.github.io/axon-releases"
  version "5.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.4.1/axon-aarch64-apple-darwin.tar.gz"
      sha256 "c996bb10d6b953f560828e843bdaa387623f8a6f1b0641b92599355bd64e1112"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.4.1/axon-x86_64-apple-darwin.tar.gz"
      sha256 "76130efb8c37eb595fbb9f02acb60ec421ebe2948a8b964a0dedc709f606ea25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.4.1/axon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bd5f36378374b2f03f6a5cbf4e88883890485a9f420145ed93134ed5a90cfed"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.4.1/axon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e66bbe048bdbb03341357782c24065680f457f9b4cccbd46df2123a54eb7087"
    end
  end

  def install
    bin.install "axon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axon --version")
  end
end
