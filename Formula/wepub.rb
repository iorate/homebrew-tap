# Formula/wepub.rb in iorate/homebrew-tap is generated from
# packaging/wepub.rb in iorate/wepub by the release workflow there,
# which fills in the version and the checksums. Edit packaging/wepub.rb,
# not the copy in the tap.
class Wepub < Formula
  desc "Publish browser extensions to Chrome Web Store, Firefox Add-ons, Edge Add-ons"
  homepage "https://github.com/iorate/wepub"
  version "1.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/iorate/wepub/releases/download/v1.1.1/wepub-v1.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "707f4b7f556ae4eb06118659d318c86a2118367438cd75db6926a24876212363"
    end
    on_intel do
      url "https://github.com/iorate/wepub/releases/download/v1.1.1/wepub-v1.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "ed0a5eb56b465dd6dbd7f2a967f6b406620d84a32b28d1dec7fae612ba49af63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iorate/wepub/releases/download/v1.1.1/wepub-v1.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03646ea33e41273bf7c28bd881844c9b1c0f80d5bd538df2bfa6d8a68496d93c"
    end
    on_intel do
      url "https://github.com/iorate/wepub/releases/download/v1.1.1/wepub-v1.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12f83d99fe49762820a4bac8c46acfb20857f242f3b3310a143a9f57feeb5be6"
    end
  end

  def install
    bin.install "wepub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wepub --version")
  end
end
