# Formula/wepub.rb in iorate/homebrew-tap is generated from
# packaging/wepub.rb in iorate/wepub by the release workflow there,
# which fills in the version and the checksums. Edit packaging/wepub.rb,
# not the copy in the tap.
class Wepub < Formula
  desc "Publish browser extensions to Chrome Web Store, Firefox Add-ons, Edge Add-ons"
  homepage "https://github.com/iorate/wepub"
  version "1.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/iorate/wepub/releases/download/v1.1.2/wepub-v1.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "f1b5a707de6da7373696d9342f360c69ec829a8462ede23ae10db55eb3a08465"
    end
    on_intel do
      url "https://github.com/iorate/wepub/releases/download/v1.1.2/wepub-v1.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "0fa8a273d2a05a006ad4f818eaa10289cb71e37439f522d19045fe4c9b6e8694"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/wepub/releases/download/v1.1.2/wepub-v1.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2fdf7910a10ce389329dfcd0ea55d4d11ea6ed0196aa82640922b510b98096b7"
    end
    on_intel do
      url "https://github.com/iorate/wepub/releases/download/v1.1.2/wepub-v1.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e1861887216055050c20a3db893e0af062e93f5ad8ea5f1d46cfc58379f5891"
    end
  end

  def install
    bin.install "wepub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wepub --version")
  end
end
