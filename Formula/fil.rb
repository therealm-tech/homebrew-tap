class Fil < Formula
  desc "Groups coding-agent sessions by topic, driven by the agents over MCP"
  homepage "https://github.com/therealm-tech/fil"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.0/fil-aarch64-apple-darwin.tar.gz"
      sha256 "f384d434deb318c50c569a98d872c59d021c5125d7927666dcce04810e15db69"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.0/fil-x86_64-apple-darwin.tar.gz"
      sha256 "910e1827b6c26ee2f182859d58e32a5a4a656e2a8b72b46b4f96beaf9f617134"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.0/fil-aarch64-unknown-linux-musl.tar.gz"
      sha256 "30328b74aa894146772714dec479d3fd8da435e78725ed12c89e9409a24a291b"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.0/fil-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d8e488a7162b2659dad8fe934baeb9de054fbe4c0a2413dc57b58034844adaa"
    end
  end

  def install
    bin.install "fil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fil --version")
  end
end
