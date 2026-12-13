class TellTail < Formula
  desc "Local tail -f and flight recorder for coding agents, MCP, and app logs"
  homepage "https://tell-tail.dev/"
  version "0.8.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.8.1/tell-tail-0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "304b0c98939d0cd6c2059cecfb9e7b4827015fab7dc9a1eb0319724196eb0e8e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.8.1/tell-tail-0.8.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e1c2c82ea47eedff6ad31a211fa170a129489c710b3211ccb0a7b4fe575be602"
    end
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.8.1/tell-tail-0.8.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "57f5a31954bac86b6af655e5c24173758f3aeff8557cd50ef5e59be5c732558c"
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
