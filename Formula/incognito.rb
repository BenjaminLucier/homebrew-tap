class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.6/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "bfc2fd1d067570b76d8d11837ed07e28cf9e3ea43e5a9fa7ef89a90e83bcf573"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.6/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "89cb72c5db68e10c3d83a9f2bf14e54d73491a5a344e52c233c8a55fdf4fea44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.6/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "553cc134e64edb4221de51074fcbfecfcbcf0fbae2a53b1fdf072449e22f35af"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.6/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d755adc325db79f01929ad7c5ec842ee1ef4003c51c962df74dc4843147ce2c"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
