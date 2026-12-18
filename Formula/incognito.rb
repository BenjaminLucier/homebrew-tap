class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.8"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.8/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "2999191f2f320e5bf56b2eb84a68b3a6e8222a31514c3622635338e0d68fe690"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.8/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "25c9ead8c66674618dcccf8c9cbbdb8b6342a598740a5bafb5f3d7f0712f4028"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.8/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "93e926c0f2af0f260d1746b53e01facda6914758ff6d49ff8fa247a567ba7650"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.8/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb9189bb99b0997be0e0cae9ef064455a0ae1ebc156af7f24e858fe081d0e421"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
