class Pussy < Formula
  desc "Cautious cat: exact in a pipe, safe on a terminal"
  homepage "https://github.com/BenjaminLucier/pussy"
  version "0.0.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.3/pussy-aarch64-apple-darwin.tar.gz"
      sha256 "730cf28cc8d2dc1fc838156f59f3807714fd37cd043fdec2c631e2bc71dd0fdd"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.3/pussy-x86_64-apple-darwin.tar.gz"
      sha256 "5601c7edd3ed0baf226e1ff3c2c2934b1fe4122a4cb28c1f3f87b11cdf3de830"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.3/pussy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9c44ecb440cf7a0a6b1966483a99b9a516b3d566c2abf25ffc39f0a9a4374f99"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.3/pussy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6cddc1aab69baaa6daf95512ab24996e21fa833a8bc970357a147a21602e0b61"
    end
  end

  def install
    bin.install "pussy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pussy --version")
  end
end
