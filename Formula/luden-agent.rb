class LudenAgent < Formula
  desc "Desktop/server executor agent (headless or UI-bridge visual mode)"
  homepage "https://github.com/byacodelabs/luden-agent"
  version "0.1.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.1.2/luden-agent-darwin-arm64.tar.gz"
      sha256 "42067ba29d66c6ef87b6707731ff223a70c72f253467554abaa0002e45ee4867"
    end
    on_intel do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.1.2/luden-agent-darwin-amd64.tar.gz"
      sha256 "a7fb4dd900fdaad4cc7d75984d9bf539a07e4bcab0c1c2a71525129964495ff9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.1.2/luden-agent-linux-amd64.tar.gz"
      sha256 "ed309d70daa8436dd549e95e5e78be20dc92a4596b927f8064a038fc1e9823e9"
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
