class TellTail < Formula
  desc "Local tail -f and flight recorder for coding agents, MCP, and app logs"
  homepage "https://tell-tail.dev/"
  version "0.8.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.8.0/tell-tail-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "deff31747888d4dcc3667dd6445a44025d516c016adf6f479cc6182af989629c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.8.0/tell-tail-0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b8c91423a0fd680d0624a0f4dd44b73c5d0a218fafb1e829fad6dc6fb1923894"
    end
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.8.0/tell-tail-0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9f0324698e99cc3f4e93191d6313fcf73273a475a0765062fd9ce7f4d1493050"
    end
  end

  def install
    bin.install "tt"
    pkgshare.install "THIRD_PARTY_NOTICES.md", "THIRD_PARTY_LICENSES", "BUILD.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tt --version")
    output = pipe_output("#{bin}/tt tail - --json --ephemeral", "INFO one\nERROR checkout timeout\n", 0)
    events = output.lines.map { |line| JSON.parse(line) }
    assert_equal 2, events.length
    assert_equal "failed", events.last["verdict"]
  end
end
