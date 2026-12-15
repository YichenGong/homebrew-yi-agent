class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.22"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.22/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "24ee2ce89829a0f3c0b1bffc728dd4105b89cfbfbc9eb863aa00bdbac28ac5ef"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.22/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "5656717fd1efdba71e71809dd5cf2b33596cc77ca6d95c8d54fa979ebb09d4e2"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.22/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a0f240abccb504b668761720503d348dbff81d3ec4b9f787516237e2f21fcef2"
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
