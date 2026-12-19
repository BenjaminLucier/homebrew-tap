class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.15"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.15/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "fe4c618f74159f72e566a6ac0060076914d6671e8d217dd948ce4b99078d7511"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.15/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "c6e67022df563304ef344b3620315890b985a17075c0225fa75d5b7aeb0b822a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.15/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b2848a6495df63f087aa6946691530fce8b8334669cd667fd91e4f92cde181f7"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.15/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1aba1a267cd1a42a0792fb8c4567e215e8adaccfcb1e710c21582aeb30a59ed6"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
