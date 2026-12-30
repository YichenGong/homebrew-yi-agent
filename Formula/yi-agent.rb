class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license :cannot_represent
  version "0.1.30"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.30/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "632e4a29a0f409c40f9f86a961de2aceb845257c6bccf1c453c83407cc242ce0"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.30/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "81f23fbba265e16e8f71ff54417a33d58853ee68596b910aed73e76269eff98c"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.30/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5ecbc144f30c1bf98c8d0be3a95feefe5cc9019470bb70f897611cda09179fad"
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
