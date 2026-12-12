class Anzan < Formula
  desc "Terminal trainer for mental math"
  homepage "https://github.com/BenjaminLucier/anzan"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.3.1/anzan-aarch64-apple-darwin.tar.gz"
      sha256 "9ade8574ac3cb5f86e0d5ec5003f7fdb6e08657c8529ddba299539f089db97f0"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.3.1/anzan-x86_64-apple-darwin.tar.gz"
      sha256 "fc826789b9c059a20030d1072d4d7a87e3ebcbcc14cb4407845d78bf2714073f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.3.1/anzan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cf9b6d9c5c4966bd9432c179c66db7ede4f7c7c4d19f46603becbc534a4c0fc6"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.3.1/anzan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1eebed06f696496ebc8771d85232595ca05030cda2029de39b279cbcfe49ab8d"
    end
  end

  def install
    bin.install "anzan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anzan --version")
  end
end
