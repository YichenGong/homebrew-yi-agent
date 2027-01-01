class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license :cannot_represent
  version "0.1.32"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.32/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "b11bd379353adfbc562f4dddd0dee8fe9027306e29bd7e17bfa55980be2c9773"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.32/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "04f40fd81b13328bbff77b483fb2310b064182f99ed5109829c9580e21e40f3d"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.32/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4d39968ead3e46683686a8509dcda82620dcdb01a35ad67ff310766ad5a7a203"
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
