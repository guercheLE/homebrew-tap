# Rendered by dist/scripts/render.sh during release. Do not edit the copy in the tap by hand.
class Axon < Formula
  desc "Semantic code intelligence for AI agents and humans"
  homepage "https://guerchele.github.io/axon-releases"
  version "5.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.6.0/axon-aarch64-apple-darwin.tar.gz"
      sha256 "2824daf72c0c0e88cbd383be9445b9d9dddc65ba847446c8ec1db04fff873ac8"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.6.0/axon-x86_64-apple-darwin.tar.gz"
      sha256 "6db349754f129a383be2bd43f8a1b4a38901c8b2f086902dffa12e19f1c9a801"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.6.0/axon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28d08f7b34a0ac8cdc9734ac23e962162315c1b14af5d63f5904a84321b6d1d1"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.6.0/axon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f008a5d9b78a61e12f855765e9fb2a10997697f3938321b857d666b36263067b"
    end
  end

  def install
    bin.install "axon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axon --version")
  end
end
