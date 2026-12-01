class Trlctl < Formula
  desc "Scaffold and validate repositories that follow the THEREALM GitOps layout"
  homepage "https://github.com/therealm-tech/trlctl"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.3.0/trlctl-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "24119963b5a1ba5829d44c0435084bd5a5e586772b070746e8023eef230bdc18"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.3.0/trlctl-1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "0d564f8f14e43f0cc9ae3f73b064df56f6cfca8272e76dd4fe5ff612c36c8faa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.3.0/trlctl-1.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "90e7b296bb6c1f6430ed4a0f4f3cb1e4a09caf09be2f0176aeb5dba23f4730a6"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.3.0/trlctl-1.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5eeec4caa3004ad04e302cc4cf3e92f0334edce45402f17489dfd496cff4f395"
    end
  end

  def install
    bin.install "trlctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trlctl --version")
  end
end
