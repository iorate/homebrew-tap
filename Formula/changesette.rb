# Formula/changesette.rb in iorate/homebrew-tap is generated from
# packaging/changesette.rb in iorate/changesette by the release workflow there,
# which fills in the version and the checksums. Edit packaging/changesette.rb,
# not the copy in the tap.
class Changesette < Formula
  desc "Version and changelog manager using the changesets file format"
  homepage "https://github.com/iorate/changesette"
  version "7.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.3/changesette-v7.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "ddaf16fe7924c48b61e04197a59c5208e86eeaf7a7d01b3a9b94dd3efeb34fb8"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.3/changesette-v7.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "db82b41ebd5ece45ece9bf6ac79fd7827aded99edc884389ae23811ae11b464d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.3/changesette-v7.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57c49056a4abc4dc4fab69e504b52b82ded9036ddfbe1026bf5b892d4d548601"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.3/changesette-v7.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "febd32dfc95844a04ea6f2737b4507c53b2fee63755dfc367423d96aba233ac6"
    end
  end

  def install
    bin.install "changesette"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/changesette --version")
  end
end
