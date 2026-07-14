class LudenAgent < Formula
  desc "Desktop/server executor agent (headless or UI-bridge visual mode)"
  homepage "https://github.com/byacodelabs/luden-agent"
  version "0.1.0"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.1.0/luden-agent-darwin-arm64.tar.gz"
      sha256 "39ec9877ac32816a0d8f5c9c872f2e15ab78d58249b663f316bc193e655fb446"
    end
    on_intel do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.1.0/luden-agent-darwin-amd64.tar.gz"
      sha256 "ff04291781718d15d8c016d9fd0ba2c6ab331315f99085aeac441b2ecc79c7b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/byacodelabs/luden-agent/releases/download/v0.1.0/luden-agent-linux-amd64.tar.gz"
      sha256 "b4da5e4d293bf633dcac4e01ec09c9e1b439bee52a9e94eaa6801039e6a4e6b7"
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
