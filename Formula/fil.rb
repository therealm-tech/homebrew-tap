class Fil < Formula
  desc "Groups coding-agent sessions by topic, driven by the agents over MCP"
  homepage "https://github.com/therealm-tech/fil"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.3.0/fil-aarch64-apple-darwin.tar.gz"
      sha256 "757bc6194fadd8a305022a7dfd6316cfc3ad24cac151ae046b9646faf159976b"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.3.0/fil-x86_64-apple-darwin.tar.gz"
      sha256 "ff9d8d1848b5a20c7900f3ddfd503d1b0eb7b2c6878ffe2aee4d299b7179bffa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.3.0/fil-aarch64-unknown-linux-musl.tar.gz"
      sha256 "67cb4c86865000e3fb85cdb7b5827ee0c10aa43e14c9b93dbdbc65e4048b9f25"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.3.0/fil-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a719c4de4ef592f75b6b9b4be370a86ed907ad427eb2ce8e1c34bd42a36adcf3"
    end
  end

  def install
    bin.install "fil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fil --version")
  end
end
