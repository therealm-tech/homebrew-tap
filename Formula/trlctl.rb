class Trlctl < Formula
  desc "Scaffold and validate repositories that follow the THEREALM GitOps layout"
  homepage "https://github.com/therealm-tech/trlctl"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.4.0/trlctl-1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "19df6b42f5070fabb1541a71f6dee062db900f65e5eb0605aa8d62dc4aaa65df"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.4.0/trlctl-1.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "3c2051c7ceda934a146920f62ba026beee4a1fe1c63c17895f5e6b95dd782d0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.4.0/trlctl-1.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "97bc36b88042b36ae6d079060230b9b115bbeeaf962851128045b95706d9f229"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.4.0/trlctl-1.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a010cf2155529c027b9818441afc8a0f440bb3bc57bb457463c34b91989b1bf"
    end
  end

  def install
    bin.install "trlctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trlctl --version")
  end
end
