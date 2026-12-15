class TellTail < Formula
  desc "Local tail -f and flight recorder for coding agents, MCP, and app logs"
  homepage "https://tell-tail.dev/"
  version "0.10.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.10.0/tell-tail-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "dd8bd7337fe7bab4bfab2b3ca000543269599473e15561252ade06fe61673f90"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.10.0/tell-tail-0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c7b638a8db148a618ae7aa24986b9bd06871c1128f8921e4ebec5ddb63e6c83d"
    end
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.10.0/tell-tail-0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b4c5f35f2c644bf0f74410114f9aff3c2b657d5928634214aa706544c72cf6b0"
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
