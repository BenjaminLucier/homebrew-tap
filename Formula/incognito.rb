class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/incognito-cli-v0.0.1/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "579e8dec4d40d669b016a55c52711f590fe34eba4405fc5e13a97508fccf8981"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/incognito-cli-v0.0.1/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "203b5237dd3e84240f542b6ef34c5ee2e10e5b914927d751d8276bef495c4b9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/incognito-cli-v0.0.1/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b7d3b039498285af42e349dfc01a361c8acf8e39a4dc79b1fe57e336047064cd"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/incognito-cli-v0.0.1/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "499fad8b2048224c0d7dd106a89269e7cba0b97db77a4076f4c41dc9c445e401"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
