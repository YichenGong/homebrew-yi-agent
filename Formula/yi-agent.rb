class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.18"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.18/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "889633e8e785a336d109a9c07cb8937bd0b39c30ee50ba055d5263720b37595a"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.18/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "1084df4e9381fc068270c2eeeea1c8d52f4340fcfb56ead38402fe4cced19c14"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.18/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "840c1d1426e0d4e4444f5004980fc434d2fd5cd74dbb03d316453be6f51e13a1"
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
