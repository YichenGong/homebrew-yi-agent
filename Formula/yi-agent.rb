class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license :cannot_represent
  version "0.1.27"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.27/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "7f3b91afbf8a49a901b0f9e61b3211a4ac38a29ca1f57d5a3114bd802bd4dfb4"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.27/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "2707641789becaf6cc3b80ea12295c34f9bfae2e32350f661f2c74535111d7a5"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.27/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9521a9e8e242f74e9c700024b9a60fe8223e47be781dfb81d43089cde48ce59a"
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
