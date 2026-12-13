class Pizza < Formula
  desc "Order pizza from your terminal"
  homepage "https://github.com/BenjaminLucier/pizza"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.3/pizza-aarch64-apple-darwin.tar.gz"
      sha256 "caf58a15192bcbe091542cc67f9e99854bbed383212af48df4dc52f285801330"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.3/pizza-x86_64-apple-darwin.tar.gz"
      sha256 "c8090f644f3e88e6312ff641cd5f70503f2c7aa2619e47a45a7b05fd4ed18e37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.3/pizza-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2cb41e11e2b7cc3e6a56ae0787073d78b30c5764eb86a8c69ce7490ae7532f1e"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.3/pizza-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d13e2d842e30779ad89f72cfe40d11407e30f73bc9f9b06b9f60b1f37b95394"
    end
  end

  def install
    bin.install "pizza"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pizza --version")
  end
end
