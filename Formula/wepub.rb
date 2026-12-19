# Formula/wepub.rb in iorate/homebrew-tap is generated from
# packaging/wepub.rb in iorate/wepub by the release workflow there,
# which fills in the version and the checksums. Edit packaging/wepub.rb,
# not the copy in the tap.
class Wepub < Formula
  desc "Publish browser extensions to Chrome Web Store, Firefox Add-ons, Edge Add-ons"
  homepage "https://github.com/iorate/wepub"
  version "1.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/iorate/wepub/releases/download/v1.1.0/wepub-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "a3febc5e1fb30d1fcc4a1119f97215e8ccc954f7665719d867e8007642f37053"
    end
    on_intel do
      url "https://github.com/iorate/wepub/releases/download/v1.1.0/wepub-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "2c8cc243879f75b173c57b964ae60fa33f1885a5e412852b247714a95d15568f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/wepub/releases/download/v1.1.0/wepub-v1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "896de753d72105c64a67e93ac2f64ee2a63e1209b76011c1355abcda25187839"
    end
    on_intel do
      url "https://github.com/iorate/wepub/releases/download/v1.1.0/wepub-v1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f104ff8d011f89f2985048ff9cf0e8a3c6849323e9a18c22dec6c4f033f66dba"
    end
  end

  def install
    bin.install "wepub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wepub --version")
  end
end
