class TellTail < Formula
  desc "Local tail -f and flight recorder for coding agents, MCP, and app logs"
  homepage "https://tell-tail.dev/"
  version "0.10.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.10.1/tell-tail-0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "96cbca9097a68075f2bfad42ecf8350cd91b5e5feb1c1e5876769f970014a629"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.10.1/tell-tail-0.10.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "030896400b96bf722a71ae25cc1435bac435f21c88c6403620a6fe064f654693"
    end
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.10.1/tell-tail-0.10.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "68447f10a20f7fdc1d74adca82758cfb587053f87b3882054d7c3a78d3162694"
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
