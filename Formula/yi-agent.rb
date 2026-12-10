class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.21"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.21/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "29e450714c04893c432895fbcde05759bd742ad0254e4972b5e0e9a7c8784bc6"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.21/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "0af54a1c637543c347bd19bedcd708045838212620d754008e3deaab5287ad4c"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.21/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5fb5a3cc04229e02ae82775283ffc11f78029c91ad4dec3b3f0058d0a29f2662"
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
