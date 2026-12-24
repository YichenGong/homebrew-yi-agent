class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.26"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.26/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "449a5c15f31cae9e081b4904522413f0afbacc2b3b46c2ce84b4238145248e82"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.26/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "8236aa8e4eaaa686279c0cac5797cbd112ad4095ed0834c6d251f4add073d808"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.26/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "454386488a4970b76a714095b40e0b8993c329825b89fe7a4b489de378f7abe4"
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
