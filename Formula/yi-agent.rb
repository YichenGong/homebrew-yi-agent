class YiAgent < Formula
  desc "A coding agent CLI"
  homepage "https://github.com/YichenGong/yi-agent"
  head "https://github.com/YichenGong/yi-agent.git", branch: "main"
  license "MIT"
  version "0.1.16"

  on_macos do
    on_intel do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.16/yi-agent-x86_64-apple-darwin.tar.gz"
      sha256 "1ad759572f7e173bc6a87bf3e2adc2c705a1057da6c3e181673a3f327a0f5108"
    end
    on_arm do
      url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.16/yi-agent-aarch64-apple-darwin.tar.gz"
      sha256 "21aa3d17573473b18f6765022e5c129a66d72ab0507cfcffccbda4ee7fdc6af1"
    end
  end

  on_linux do
    url "https://github.com/YichenGong/yi-agent/releases/download/v0.1.16/yi-agent-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "417b1219b8a326c014ebc811abba340d1e0610675c3c483fa228c820461ceda2"
  end

  def install
    bin.install "yi-agent"
  end

  test do
    assert_match "yi-agent", shell_output("#{bin}/yi-agent --version", 0)
  end
end
