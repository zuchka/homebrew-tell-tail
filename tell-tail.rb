class TellTail < Formula
  desc "Local tail -f and flight recorder for coding agents, MCP, and app logs"
  homepage "https://tell-tail.dev/"
  version "0.9.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.9.0/tell-tail-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "a10f03830ed93868b0f9fcdba1687de9c3873584e280fd7ecdf138f368e783b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.9.0/tell-tail-0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7db27e2bf2f860367bbaa4b427d71d079d06399c081a0230f374b826bf19cda1"
    end
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.9.0/tell-tail-0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "297db4840b50adf2a6fd7ec0c23b6c24a4c90500e5a3a8661564dd8811ae48bf"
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
