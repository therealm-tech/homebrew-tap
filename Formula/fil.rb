class Fil < Formula
  desc "Groups coding-agent sessions by topic, driven by the agents over MCP"
  homepage "https://github.com/therealm-tech/fil"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.2.0/fil-aarch64-apple-darwin.tar.gz"
      sha256 "bdc41c137142d2ecd98fbcd074c54667eb56c9e16b01d7f6ef188f78eaece197"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.2.0/fil-x86_64-apple-darwin.tar.gz"
      sha256 "62080dc211a3f8df3c946b3433eeed2ac2c1fa073f58f354139e50ad7ce5dcc1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/fil/releases/download/v0.2.0/fil-aarch64-unknown-linux-musl.tar.gz"
      sha256 "729bd88066f4b09f49e1eb63cc40d349fb5c951d3948f6976b580b1ea2fa89db"
    end
    on_intel do
      url "https://github.com/therealm-tech/fil/releases/download/v0.2.0/fil-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1bda7c42faf3829a2877f7244e4156680490404dda76d2f21a87866760fb04d1"
    end
  end

  def install
    bin.install "fil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fil --version")
  end
end
