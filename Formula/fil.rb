class Fil < Formula
  desc "Groups coding-agent sessions by topic, driven by the agents over MCP"
  homepage "https://github.com/therealm-tech/fil"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.2/fil-aarch64-apple-darwin.tar.gz"
      sha256 "dbc38444e2b4c2597e6e98c02e2519dd1233d507c615d7063de2bce46b22856f"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.2/fil-x86_64-apple-darwin.tar.gz"
      sha256 "660b1a63bcf69d66b602ad33c4dc2069ae805d0b3f699f0a062e4f0a412806f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.2/fil-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cacdde80322ffc6489046117c319f050e0ecac71b1e408efff13e20b19a98577"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.1.2/fil-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee7bb4b91db9d68e20741fbdf7842e2d1bca6a2c83661a9c04ca85dfcdbd7452"
    end
  end

  def install
    bin.install "fil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fil --version")
  end
end
