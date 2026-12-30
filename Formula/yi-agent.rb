class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license :cannot_represent
  version "0.1.29"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.29/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "eabde32c5cb0717b17705afed3d0fdde1971e213832a1a2b91517fc17779e19f"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.29/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "a59fb38d922b7f3d3373f09f88d7825bc656d4c5ab5430dc221714cbeaa132c9"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.29/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "721c3a8e31d1b104d5a4a601baed7cd5f0d0a43b6376059824d7125facc02c45"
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
