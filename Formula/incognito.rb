class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.7/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "fe383640fb00b9dd2d295c7d8134d81d66935548a0a51585d98373123c7386a2"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.7/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "4e24bb2c1473254847f560a02b1ddc24c79f3ced2cb53782a9117a57f7ab823c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.7/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7afa3ba9c4033886d7b18b4495859db55c2768078836e317ee66f123e4aec841"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.7/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "70649edef3748748b64ff8d4ec2df1e8bf76b941d4eb275b90454f77f5a8ed37"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
