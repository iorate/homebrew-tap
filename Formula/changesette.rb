# Formula/changesette.rb in iorate/homebrew-tap is generated from
# packaging/changesette.rb in iorate/changesette by the release workflow there,
# which fills in the version and the checksums. Edit packaging/changesette.rb,
# not the copy in the tap.
class Changesette < Formula
  desc "Version and changelog manager using the changesets file format"
  homepage "https://github.com/iorate/changesette"
  version "7.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.0/changesette-v7.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "3e4181503e8ebd30d402bf146ede2993bf9d3ba5d9ec42acc96938e5ab03c36e"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.0/changesette-v7.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "18760b1d43cd9a4cfab468db41ae98b393c1e1d5a752e64a8dd2c7fc84d493c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.0/changesette-v7.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dcfa8f259a73ff01bd205bd27234fbd1a6a2590a321435d3abc1cb7085c3f839"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.0/changesette-v7.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "210d6f7b3e39c016f01353736b97bdf65361cbfb55ab50774e02e545bc4a6922"
    end
  end

  def install
    bin.install "changesette"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/changesette --version")
  end
end
