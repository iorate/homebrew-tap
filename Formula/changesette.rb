# Formula/changesette.rb in iorate/homebrew-tap is generated from
# packaging/changesette.rb in iorate/changesette by the release workflow there,
# which fills in the version and the checksums. Edit packaging/changesette.rb,
# not the copy in the tap.
class Changesette < Formula
  desc "Version and changelog manager using the changesets file format"
  homepage "https://github.com/iorate/changesette"
  version "7.5.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.5/changesette-v7.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "318235d981e8a82e150069f3948c64bcecb9a0df41d719011b646e4f6c7134c2"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.5/changesette-v7.5.5-x86_64-apple-darwin.tar.gz"
      sha256 "55d1cae946868cd584f8d88f1f0b27b874f4062a2c0fa5cc7aed728b300d7a82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.5/changesette-v7.5.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f43777fc6174cc172e566d073444438636f10650ee1c1b17acf955e18e617f9"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.5/changesette-v7.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6170a2b9199c96e3ce2725cd97bb6ffee492859e9f08f5a48abfdded549c7ec3"
    end
  end

  def install
    bin.install "changesette"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/changesette --version")
  end
end
