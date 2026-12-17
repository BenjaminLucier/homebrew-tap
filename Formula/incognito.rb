class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.4/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "035025a7c8014e45cb3b7d996a9a8fd128a73f012797ea5813952a418a17cecf"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.4/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "5705bde41d17f6ec513bb7cf79e02c7a0733672e2280cbe7c482a326b328151e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.4/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "79dfb6a63b007400e0cec3f20dffce16d2eaa130578ddb7ac923ba03ca58508c"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.4/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a84c3e3f9f689b04106c1ac17206ea2b9f189d4282e05ad7258c18d23b86707f"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
