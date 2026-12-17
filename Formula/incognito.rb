class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.2/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "b94f06bdbfdcc96d8ce928d4267f53eea568219123ff690ef7a89235e1011dc7"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.2/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "7758263b8bc0845627adc8b9509afa22f5a911e3625fd405c2500a064cd20c90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.2/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "20de58b6966e76282279c5446f704ce3c0cf46016052c1267795c6935cd93496"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.2/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0abd2a771a07a4ad4197a03e7f6d1e5d62e144e79b584833014e84a0975c86f9"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
