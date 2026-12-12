class Fleetperch < Formula
  desc "FleetPerch: open-source, local-first real-time monitor and dashboard for AI coding agents: Claude Code, Codex, OpenCode, GitHub Copilot."
  homepage "https://fleetperch.com/"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/MohammadNaimDahee/realtime-agent-monitor/releases/download/v0.4.0/fleetperch-aarch64-apple-darwin.tar.xz"
      sha256 "cfbf1fef421ab2b83a8c607ea4c30c43f689d968000ae370df0d9bd8c13ee67e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/MohammadNaimDahee/realtime-agent-monitor/releases/download/v0.4.0/fleetperch-x86_64-apple-darwin.tar.xz"
      sha256 "0faeedaaab3a75d6e7439518bd66c618ce3d7e365e8ce1cf7c72f94c9cac99e2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/MohammadNaimDahee/realtime-agent-monitor/releases/download/v0.4.0/fleetperch-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3b8bb932bd9d023f42acf231b2f96750edf6a1ff6fe46a91b6ec10f924e8a990"
    end
    if Hardware::CPU.intel?
      url "https://github.com/MohammadNaimDahee/realtime-agent-monitor/releases/download/v0.4.0/fleetperch-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "70cef155f9d45031eab1516ee9b7816293e5950568ab30aa538fda3582d20b84"
    end
  end
  license "MIT"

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
      bin.install "fleetperch"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "fleetperch"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "fleetperch"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "fleetperch"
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
