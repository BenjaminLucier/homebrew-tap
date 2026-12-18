class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.12"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.12/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "f131c82a0d296b045a84d1ea66e410b6d3ab9a21b523962c9c5f19e8ddee4b8c"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.12/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "9fd10266e1eb71bd950e22d7f2be3dfc34422a23862e505544046392042ceaab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.12/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1da2fca20e937f07ad6f51d4fe9f578e390632b936cb6f58418a4375ec351443"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.12/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b1630b50b0772180d207db1a638b53783a253c7365e47a1c37f70f047ca0c3e6"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
