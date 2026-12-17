class Trlctl < Formula
  desc "Scaffold and validate repositories that follow the THEREALM GitOps layout"
  homepage "https://github.com/therealm-tech/trlctl"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.5.0/trlctl-1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "3442fcbf377af415058435ddad9e8d875486bc358be1a74be4478642479662e2"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.5.0/trlctl-1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "79fafab75168d8fbe416f870d44ba382a86a75a763b99af1a7145fbbd00382b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.5.0/trlctl-1.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2d581f11b5b2dfb4c89f7ada0e4886363de73d5873324e2717f8aa7ef81be801"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.5.0/trlctl-1.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d25bb7092c782b03b4bbf9666d1a659f24f88e0fd68c9c8785b72334537e52bc"
    end
  end

  def install
    bin.install "trlctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trlctl --version")
  end
end
