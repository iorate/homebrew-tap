# Formula/wepub.rb in iorate/homebrew-tap is generated from
# packaging/wepub.rb in iorate/wepub by the release workflow there,
# which fills in the version and the checksums. Edit packaging/wepub.rb,
# not the copy in the tap.
class Wepub < Formula
  desc "Publish browser extensions to Chrome Web Store, Firefox Add-ons, Edge Add-ons"
  homepage "https://github.com/iorate/wepub"
  version "1.1.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/iorate/wepub/releases/download/v1.1.4/wepub-v1.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "6ae2e4749e36adfeb758b57371e6548328956b345213bf45a9878af65f3c6dab"
    end
    on_intel do
      url "https://github.com/iorate/wepub/releases/download/v1.1.4/wepub-v1.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "c8f92989bef6f04027376f96cdfe27f5d2007fbdb931c5c64972f102efc0ef58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/wepub/releases/download/v1.1.4/wepub-v1.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f0ed182509641666e984de7fbb07436993169d47cce4d22a752a8a3b695b9b9"
    end
    on_intel do
      url "https://github.com/iorate/wepub/releases/download/v1.1.4/wepub-v1.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f26991fe6042dcce793e014f84925f1e481ef6383182a69f56265f53975cfb9f"
    end
  end

  def install
    bin.install "wepub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wepub --version")
  end
end
