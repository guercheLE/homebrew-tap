# Rendered by dist/scripts/render.sh during release. Do not edit the copy in the tap by hand.
class Axon < Formula
  desc "Semantic code intelligence for AI agents and humans"
  homepage "https://guerchele.github.io/axon-releases"
  version "5.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.5.0/axon-aarch64-apple-darwin.tar.gz"
      sha256 "2a2d9a27379026c2af8d4bf0d8ab93e4105176d59d906dac6a16eccbf05903b0"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.5.0/axon-x86_64-apple-darwin.tar.gz"
      sha256 "388f62ff2b530649b4b17cdcfbb8fdcde540c5c1fcecd3ddf6bbea0f5c205358"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.5.0/axon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a1848802fa125f75f995352feb711894d571dae458488a0757cbae3c1ed8a71"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.5.0/axon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7de148711f81cd9691b9ce9a84e46544f74d1b169734bf6c06bb5224ee191be6"
    end
  end

  def install
    bin.install "axon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axon --version")
  end
end
