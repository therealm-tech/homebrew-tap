class Fil < Formula
  desc "Groups coding-agent sessions by topic, driven by the agents over MCP"
  homepage "https://github.com/therealm-tech/fil"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.3/fil-aarch64-apple-darwin.tar.gz"
      sha256 "e15b793d5950df95c4b28591669de96bcde6413882e8df9bb2781fa5aa97b6ae"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.3/fil-x86_64-apple-darwin.tar.gz"
      sha256 "4a79c7aed19c3f46494126e5fe8703a4f70f5ecfb30c441c81727a24dd5f40ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.3/fil-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f83ac3844b90c6408cfd8b72a5c77983c1c16fc9c33f158e12bb0ddae4c1aba"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.3/fil-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a7944aa5fdd42b3f8206632f8822100572a60eae5abb4d3f39466f92914ee14c"
    end
  end

  def install
    bin.install "fil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fil --version")
  end
end
