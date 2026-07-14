class LudenAgent < Formula
  desc "Desktop/server executor agent (headless or UI-bridge visual mode)"
  homepage "https://github.com/byacodelabs/luden-agent"
  version "0.2.0"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.2.0/luden-agent-darwin-arm64.tar.gz"
      sha256 "9c52b7a44d997f747d93910a98d20d77d167c9a65d4d3e18826e3f78c9bb3206"
    end
    on_intel do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.2.0/luden-agent-darwin-amd64.tar.gz"
      sha256 "303521d7d2a512d68ef1c2bc06ae83272373096c67cdad5bd53a48387d88c8ef"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.2.0/luden-agent-linux-amd64.tar.gz"
      sha256 "6a4606118593e66731f40f1b9102ae329c5dfaa1cdb49aec44350f46109778ae"
    end
  end

  def install
    bin.install "luden-agent"
  end

  test do
    # as of v0.2.0 the internal identity string matches the public name too
    # (source repo renamed alice-agent -> luden-agent, see ADR-0050 addendum).
    assert_match "luden-agent", shell_output("#{bin}/luden-agent version")
  end
end
