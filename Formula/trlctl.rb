class Trlctl < Formula
  desc "Scaffold and validate repositories that follow the THEREALM GitOps layout"
  homepage "https://github.com/therealm-tech/trlctl"
  version "1.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.4.1/trlctl-1.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "cca05cab7b1284ef6a2386d599fa9741603c9d3d0e98f7cdbd4979efaddccf5e"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.4.1/trlctl-1.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "10440aee180b752c0fe9d33b2c9d26c3e7b285ae57f52938e6917b8b3d6a8f05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.4.1/trlctl-1.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "44e217f153f01a526a9790689beead41a07613d3cba5a1e0e5c9303fb145386e"
    end
    on_intel do
      url "https://github.com/therealm-tech/trlctl/releases/download/v1.4.1/trlctl-1.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "297ab965cce56b3269c8dc3149199e2322172fe2084b9713760c3fe31a4c7a84"
    end
  end

  def install
    bin.install "trlctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trlctl --version")
  end
end
