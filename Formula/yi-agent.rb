class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.23"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.23/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "6922b767950dc1683307ac4cd35c4fec00956267cb4fb98197b234b9ecf57391"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.23/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "70f4b613beaa63d634bd93f681c8017fe280b3f12f2e0461b81a9cea55b72175"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.23/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "59e665ed3ca64dcae05ead1caad5af9fc7f196a5ffda2dd0dbef0c50f87c22a0"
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
