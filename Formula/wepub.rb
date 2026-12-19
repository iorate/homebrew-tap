class Wepub < Formula
  desc "CLI to publish browser extensions to Chrome Web Store, Firefox Add-ons, and Edge Add-ons"
  homepage "https://github.com/iorate/wepub"
  version "1.0.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/iorate/wepub/releases/download/wepub-v1.0.8/wepub-aarch64-apple-darwin.tar.xz"
      sha256 "bc7359213b0b0999205c720959dda7208c5b1462146da3e1542a1d1d35cec149"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iorate/wepub/releases/download/wepub-v1.0.8/wepub-x86_64-apple-darwin.tar.xz"
      sha256 "4d3ad08530d1f9fd38a9e97e9876bde28a23bae431a46bceed659e6cfd609a43"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/iorate/wepub/releases/download/wepub-v1.0.8/wepub-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bee5b58061883ddb3519312785d0c3c59b2f846e3c91ec2bccc76e89e95e7db3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/iorate/wepub/releases/download/wepub-v1.0.8/wepub-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "43bd8fe6b75bd8695024087a3601a1509e19af61251a489e2f7fe50a72ae06f6"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "wepub"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "wepub"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "wepub"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "wepub"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
