class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.25"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.25/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "33dcb3fe282e158de2526b44ec189b265b937487a5011ae8dd40dcc50cf21786"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.25/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "1ad3a5c2f81f33300280b4377eb09aff2079684526d92d7d705600c300df9e01"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.25/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6448e77ac3fc76bd1137cda03c23864e86fe94f85ccfc8071c0eebf56b584870"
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
