# Formula/changesette.rb in iorate/homebrew-tap is generated from
# packaging/changesette.rb in iorate/changesette by the release workflow there,
# which fills in the version and the checksums. Edit packaging/changesette.rb,
# not the copy in the tap.
class Changesette < Formula
  desc "Version and changelog manager using the changesets file format"
  homepage "https://github.com/iorate/changesette"
  version "7.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.2/changesette-v7.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "9f86e86b95e8d861a73c3d39aff38e4daf51ba9bb899522b04ac434ca88a9381"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.2/changesette-v7.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "885e96cb04bd0b43d58e39de41a722e1f758205206b739541c70613208196fd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.2/changesette-v7.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac578480b32a3e2f0b1b993bd6559f18d7c81421882a336a168f28bb667bbe2c"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.2/changesette-v7.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77fc740d41bb11951788ad2d551ea286595922fc5c459b69b80389933cc1a3a0"
    end
  end

  def install
    bin.install "changesette"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/changesette --version")
  end
end
