class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.14"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.14/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "84604f9f72a5b3a61fde4e34a69625ff2c7c15f203fd0fd249fa67946e2915fa"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.14/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "e9492bcaa4d1f64aaee0f02e8ea43ca042326d1dc1186001795afbf2a2fdd0cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.14/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "26bf6a0e2477bd2b4ccfeb95e0c7a78d0980e53a84b70da80db08cde3d2d26d8"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.14/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "876bd14f39cf79a1c6aa7eafbafa09c1fc28d88352fa5c87f7e46b7df9a80800"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
