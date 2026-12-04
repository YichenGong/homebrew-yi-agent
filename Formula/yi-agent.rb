class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.20"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.20/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "21a5ca932c2fcc4271058aa8c6828846198f89bf62776f6e74ca8cd4b80429d1"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.20/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "8108ef2d4ab6d98f72b0fdd0d148c025dc48ab804274cc783170ba4fea287e86"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.20/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "376009255e0cd7c20fbaa4260878c606d0c0932665b35a1a2345afa8e124286d"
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
