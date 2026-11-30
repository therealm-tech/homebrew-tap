class Trlctl < Formula
  desc "Scaffold and validate repositories that follow the THEREALM GitOps layout"
  homepage "https://github.com/therealm-tech/trlctl"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.0.1/trlctl-1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "602494f71cc4251cc53cff6ec9ca61d4544d93ca33fb1ab5e75d1b154633f309"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.0.1/trlctl-1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "4ca1f923446d3e02c0290261505101f3a3d7c093f5b29a0391013f09eeb130b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.0.1/trlctl-1.0.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a3e3bd12759bf14d7e64f5d94362be9a46e35e98a013138fdef9f65b6293c308"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.0.1/trlctl-1.0.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "528548f5436df97d041a762446ada3116b09013fcb325f9e9d0555f24d07a450"
    end
  end

  def install
    bin.install "trlctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trlctl --version")
  end
end
