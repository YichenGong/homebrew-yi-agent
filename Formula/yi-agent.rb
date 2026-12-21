class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.24"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.24/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "4a1c6f4ec18678e6f45a3b6a7eecede48ac170af9e967ca0ea667f6a4fc62bb8"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.24/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "5e795d7fc90669206e8b0f54a3128d1bb9966e3b06380957378b4e9db9674b05"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.24/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4631f57aa097dfe2f42ba30939c19ecf6b0caf5237db0cd4e970978af87ec7f8"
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
