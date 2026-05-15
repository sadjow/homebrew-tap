class Aith < Formula
  desc "Account profile switching for AI coding tools"
  homepage "https://github.com/sadjow/aith"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sadjow/aith/releases/download/v0.1.0/aith-aarch64-apple-darwin.tar.xz"
      sha256 "f0d612e2dd5b0a9c81bf25d65530f1ca4a38e212a66b6e0fa4dfecf3f9797606"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sadjow/aith/releases/download/v0.1.0/aith-x86_64-apple-darwin.tar.xz"
      sha256 "435fd5c5c4ce2d82436d3ad3a55885e9b2a5ce49a924416008cc81ac0620f692"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sadjow/aith/releases/download/v0.1.0/aith-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "664260b27bb6367137aebd5193ab531bf7c15fd5969879ebe9f8f76cd16c04cd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sadjow/aith/releases/download/v0.1.0/aith-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1e66da38d0bab9d5d12fd461e7eba9a37d0a6fce5ccace0487b094ef4be49cdd"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "aith"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "aith"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "aith"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "aith"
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
