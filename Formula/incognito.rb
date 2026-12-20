class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.19"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.19/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "c06833ec10848992f52fb74ef74f44958e930db8b1d17847fbe06ce24c072bae"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.19/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "2aac9043c066104584627256f25ad7f0fbc2e3d09ba39a5f0bf8680399b6567e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.19/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "925b822ea5eb119055b676a7971506e5ce61e21d6c63ff3ee5bb51e09d4ff3fe"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.19/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2fd2a5ac3beb8adbc02283a89842e794967ebbffc0837cb1b6583c0fed94d630"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
