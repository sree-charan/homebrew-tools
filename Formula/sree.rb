class Sree < Formula
  desc "Terminal-based AI assistant built in Rust"
  homepage "https://github.com/sree-charan/sree"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/sree-charan/sree/releases/download/v0.1.0/sree-aarch64-apple-darwin.tar.gz"
      sha256 "648ac04785085ad6fc51e63884bb43b35c239e5bb7e9f0ed4f4e9e3f3f7fec8f"
    end
  end

  on_linux do
    url "https://github.com/sree-charan/sree/releases/download/v0.1.0/sree-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b2ebe3bfd07fbbbb3b4dea676fdd1c035295f905d246f2c7c9bea8b7cd040152"
  end

  def install
    bin.install "sree"
  end

  test do
    assert_match "sree", shell_output("#{bin}/sree --help", 2)
  end
end
