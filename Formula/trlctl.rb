class Trlctl < Formula
  desc "Scaffold and validate repositories that follow the THEREALM GitOps layout"
  homepage "https://github.com/therealm-tech/trlctl"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.0.0/trlctl-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "82cfe32cda3981495d13252d0c7c08fba257cd91b0d389f6b6ea5324656ab4e6"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.0.0/trlctl-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "58aa9c4fd84bf4d39f4b08d6c63ec88762aa6ffe1129a5381ed9afe327083dbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.0.0/trlctl-1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "38a5ccd625ff64d6ca384d03d0f5782d48cbd44de7c99c944df03afaa39de191"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.0.0/trlctl-1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c52515661071cd67a55a6a78b3cd344c51ca8de3aca89bb7799210c86ab3f7b3"
    end
  end

  def install
    bin.install "trlctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trlctl --version")
  end
end
