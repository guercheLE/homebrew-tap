# Rendered by dist/scripts/render.sh during release. Do not edit the copy in the tap by hand.
class Axon < Formula
  desc "Semantic code intelligence for AI agents and humans"
  homepage "https://guerchele.github.io/axon-releases"
  version "5.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.4.0/axon-aarch64-apple-darwin.tar.gz"
      sha256 "75a2d08545d04556da3832380a22bc52a0914f31c0b95bec0a25702f12a3e19c"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.4.0/axon-x86_64-apple-darwin.tar.gz"
      sha256 "76424800a1663853cb4dc872a900f159b629fcdbb4eb674ace1f79cdc964f9c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.4.0/axon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4375efaafb4bc1c7d18d6e102bb98cac15ec8fe0a1d06fd1520a8c71c6d2973"
    end
    on_intel do
      url "https://github.com/guercheLE/axon-releases/releases/download/v5.4.0/axon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b27902f5962a11412ef3d87650c1bd83280608b01b88f8b036b50a4fab82279"
    end
  end

  def install
    bin.install "axon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axon --version")
  end
end
