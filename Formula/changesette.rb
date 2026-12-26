# Formula/changesette.rb in iorate/homebrew-tap is generated from
# packaging/changesette.rb in iorate/changesette by the release workflow there,
# which fills in the version and the checksums. Edit packaging/changesette.rb,
# not the copy in the tap.
class Changesette < Formula
  desc "Version and changelog manager using the changesets file format"
  homepage "https://github.com/iorate/changesette"
  version "7.5.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.4/changesette-v7.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "3dcfac263d38c290a8d259b337280f671a14e460069ac3e0bd3638248333faba"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.4/changesette-v7.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "3301daed5046f19cd46c43f874da93b848a27cd9d51c6d7e646555526acbdf12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.4/changesette-v7.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ef19c62e94d96e34e46bc6ee6f45e25beb883d904e1604a0904ffa038df54cf"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.4/changesette-v7.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d47b4064d939e6c78227cfc1a60bbec335b19e4b1049d7f6e94681b383bd36c3"
    end
  end

  def install
    bin.install "changesette"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/changesette --version")
  end
end
