# Formula/wepub.rb in iorate/homebrew-tap is generated from
# packaging/wepub.rb in iorate/wepub by the release workflow there,
# which fills in the version and the checksums. Edit packaging/wepub.rb,
# not the copy in the tap.
class Wepub < Formula
  desc "Publish browser extensions to Chrome Web Store, Firefox Add-ons, Edge Add-ons"
  homepage "https://github.com/iorate/wepub"
  version "1.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/iorate/wepub/releases/download/v1.1.3/wepub-v1.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "cf8e6d3c593272677483d29cd0badb7be13528d4cf3c15b3578e23f2f075aa0a"
    end
    on_intel do
      url "https://github.com/iorate/wepub/releases/download/v1.1.3/wepub-v1.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "8733a6f12a467d9848ac8d0b7fe111dba3cac00ad0e29b133494a8fe36a093cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/wepub/releases/download/v1.1.3/wepub-v1.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2955e1e305c686486ac9660116545710ed94e7cda2f2f0aae28496c055dd1011"
    end
    on_intel do
      url "https://github.com/iorate/wepub/releases/download/v1.1.3/wepub-v1.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aaabd5474aac51074681603e51a68acdd322e8d2b6b9dfeb366d8506550631ae"
    end
  end

  def install
    bin.install "wepub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wepub --version")
  end
end
