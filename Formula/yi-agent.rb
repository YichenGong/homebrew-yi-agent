class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.19"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.19/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "0f040796b2cb3b580a3962aa00aad85b2e5f3d2978c6dae6bb0884d6ad20493e"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.19/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "98fb7ef34711c26eb8fb41841c9c37c187cb9267540698395cd8caef674fc9b5"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.19/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1424511ef2c985664fe9326243f889b5f08bc8bffd9681dad51ba0bc87882e8f"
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
