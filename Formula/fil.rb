class Fil < Formula
  desc "Groups coding-agent sessions by topic, driven by the agents over MCP"
  homepage "https://github.com/therealm-tech/fil"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.1/fil-aarch64-apple-darwin.tar.gz"
      sha256 "90aeae6b9b5f7f124bbf5f7b421e6473c39e08285cb1b8e5a5ea2d7c7dd5f2a5"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.1/fil-x86_64-apple-darwin.tar.gz"
      sha256 "58a2d075d28dd8b5b51224becf47d0058f86c59b5dfa71ea68487b4c5c78229a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.1/fil-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6f80426529ce6f05edbc26123d813b28ae82f9f8cc5e717a2f420ce5871b0c18"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.1/fil-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bcd7644ff93d2cdb73b9e316d6e065f0b833455388288174ff4628dbab16f0ae"
    end
  end

  def install
    bin.install "fil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fil --version")
  end
end
