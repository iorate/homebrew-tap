# Formula/changesette.rb in iorate/homebrew-tap is generated from
# packaging/changesette.rb in iorate/changesette by the release workflow there,
# which fills in the version and the checksums. Edit packaging/changesette.rb,
# not the copy in the tap.
class Changesette < Formula
  desc "Version and changelog manager using the changesets file format"
  homepage "https://github.com/iorate/changesette"
  version "7.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.1/changesette-v7.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "abb811132b3841716bbf357fed6c790f959a7cac8e606284dbfd27f24b058ce6"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.1/changesette-v7.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "93517cbb3eaad655dc01af73099c5bbaf1d27413c5594727a47312bb7a022366"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/changesette/releases/download/v7.5.1/changesette-v7.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a27524c0afa086fcef3ac287f4cbe710922c32874a6492063156926bcb99bbdc"
    end
    on_intel do
      url "https://github.com/iorate/changesette/releases/download/v7.5.1/changesette-v7.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "243d9e6f079c9ab1d7c23dd8e5c673bf524f550435c55bfee28651e5a3ccc100"
    end
  end

  def install
    bin.install "changesette"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/changesette --version")
  end
end
