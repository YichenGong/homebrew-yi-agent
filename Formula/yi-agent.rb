class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license :cannot_represent
  version "0.1.28"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.28/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "c86fe7c6d6d1765c9a16ec48dc3df0dc9bdf633c2196bd7d0700b48211027ef5"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.28/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "2ddf4fba1012ed85c437a17de9a6f47562e67bcfa88b381261508010bb9c2853"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.28/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "3a461db9f620366a4a3d6afa0960a5da536892166d21744a0bc0424ebb8aff0f"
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
