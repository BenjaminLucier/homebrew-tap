class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.11"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.11/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "b6d9cc5097b9be5f0d6feadb7b7d1e6e6e83a3a01da70ad3dfc9cd2f58bd800c"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.11/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "77c5c49341913ac6eb1fa7702039fb35595c1dd9b0b9a62898180d7a6e41e77a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.11/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bb05ba743b74c69856e0d634d0b1b82fe7902e18482ff056e5a8a0e97a265d74"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.11/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a2e37924b268816e2a46c00a169fb463805017313f91e67b427dda9cba21dac2"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
