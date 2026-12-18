class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.9"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.9/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "86209630e36c0abf21fa2b950568d625b1d8d96ec29c81e6e260e4bd9632f1f5"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.9/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "1e7886490a8303281e286fad12c3e01ea243da53d8ecce56015cb452d6671d71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.9/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0a71bb38a24996f1dafcc0578e011b699c57e0e8957339172e850d1a18939bb4"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.9/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4ae4672a36104627ee11429fcd35065d2e4cb731401b4c2a36339c8ba3b88e0a"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
