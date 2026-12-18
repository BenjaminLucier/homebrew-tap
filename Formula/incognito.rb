class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.13"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.13/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "3cc17cec06ba16d3b919b4c78e26c51c961c48ad21543fa1271df90778422509"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.13/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "f5291f447cdda0673953c7b13393f6c3b9a19fb415fa4c3f06beb7322e89233f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.13/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "06e9664671c29148517769650216ed706bb11fb5f11cb9a8cc946b83fc222636"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.13/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2fba99bd5add2efcb503b7e7bd6b73efe2b761737aebb896ba1c26975bc8ab77"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
