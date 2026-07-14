class LudenAgent < Formula
  desc "Desktop/server executor agent (headless or UI-bridge visual mode)"
  homepage "https://github.com/byacodelabs/luden-agent"
  version "0.1.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.1.1/luden-agent-darwin-arm64.tar.gz"
      sha256 "d76e8c95ca9e6e77dd22d860d438c960a289718c9ec0bb7130863f370fbb8c1b"
    end
    on_intel do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.1.1/luden-agent-darwin-amd64.tar.gz"
      sha256 "4d00d773ec45a9d71817e12362467c7ed5b148639eeb4f476dc76e1a5a486ee6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.1.1/luden-agent-linux-amd64.tar.gz"
      sha256 "1ece61a7eca278a35bfe6c2e716da3346e7a5f065edc0a2b1223c0a902cd6f45"
    end
  end

  def install
    bin.install "luden-agent"
  end

  test do
    # internal version string is "alice-agent N1" — luden-agent is the public
    # distribution name only, the binary's own identity string is unchanged.
    assert_match "alice-agent", shell_output("#{bin}/luden-agent version")
  end
end
