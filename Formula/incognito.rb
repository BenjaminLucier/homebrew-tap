class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.10"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.10/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "bb9dbf966a31f2c2a4565d0c714c8ffb37b33489cd70fafe6a12e1217310eb95"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.10/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "bbfc9cbb0c07807225376d93e4367a915035d90baaca011129c4624297ca016a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.10/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "551de56ea51022b48f9a1f7397e35ae6eb455fc7eabc85f872aa62027d7f0ee8"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.10/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ae095225a903ea4844b10161dcaa7fa7a9e374fa4ba9e18c7af7fe123f9ac2e3"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
