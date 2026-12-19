class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.16"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.16/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "5b653077e9d730da783dd054e894f4c514fd00220ca8c0ecc26a008d3cb4f7aa"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.16/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "47e88e2b457bb35749210b16e814677820fd8049b9fcf2759953a472dcc7aaa2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.16/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "21c49571bd3d30a5f5da2ab0ad21ce170356e0ead6aae4b9f4373eebf98dd4fd"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.16/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6197682cfc76d36dfe8d539a91fd0e72016821fe098e443598803aa2ea79d5dc"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
