class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license :cannot_represent
  version "0.1.31"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.31/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "e4699e5b067853e2361ff9f84b070a1f2537b902c73c5e3f439e0b9dbd14af2c"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.31/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "9bd3a47b389ae73dc3c7c6ad0cf5aab34b7696ed837fa3c411fdc15e540badca"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.31/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8726c4be1401d56cf1f8a22e8bbd7d1a70213d0d00dc983c56df50ec4e9d77e4"
  end

  def install
    bin.install "yi-agent"
  end

  def caveats
    <<~EOS
      If `yi-agent` is not found in your shell, ensure Homebrew is in your PATH:
        eval "$(#{HOMEBREW_PREFIX}/bin/brew shellenv)"

      If `brew link` skipped linking because another `yi-agent` (e.g. from npm or a local build) already exists at #{HOMEBREW_PREFIX}/bin/yi-agent, switch to the Homebrew-managed binary with:
        brew link --overwrite yi-agent
    EOS
  end

  test do
    assert_match "yi-agent", shell_output("#{bin}/yi-agent --version", 0)
  end
end
