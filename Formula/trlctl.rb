class Trlctl < Formula
  desc "Scaffold and validate repositories that follow the THEREALM GitOps layout"
  homepage "https://github.com/therealm-tech/trlctl"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.2.0/trlctl-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ef971c9580fe7638b57825112952e9c2963d9dce95fa6dccc5cecb089dfbfea4"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.2.0/trlctl-1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b94225be03aecdb28a8473cdc085f80c696a65dbfc060f278331e8ab34270f5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.2.0/trlctl-1.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "901b480dc736d983efad8c8c4e645fbcdba206c9ff6e325dcad1c12354232aca"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.2.0/trlctl-1.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3423b704802317e92caeb7487949a73d05db94ae6bbb8c1a8082732f42c0abb0"
    end
  end

  def install
    bin.install "trlctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trlctl --version")
  end
end
