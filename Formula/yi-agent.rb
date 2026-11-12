class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.15"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.15/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "ae9d757d21054046bedc6322230984089486df2e13cfc494fe788037486004a9"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.15/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "5cb9eac027b6ff674b8a0ed6aca80d5b4169753bcc9cbb78f1dc55d38c6804d9"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.15/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7e5328d4e6f3b1dc3bacae330398abecda0099ea8f39842cad6c139de39331de"
  end

  def install
    bin.install "yi-agent"
  end

  test do
    assert_match "yi-agent", shell_output("#{bin}/yi-agent --version", 0)
  end
end
