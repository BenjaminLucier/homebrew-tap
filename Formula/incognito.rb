class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.18"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.18/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "395f34a1feaa697e909d1b4a9faecbd7cee0bf998d674bc64e748d3e9a8e07b1"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.18/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "7a8f817c92edbc51ee844c1dfe74c5ec22b2c80ec2310de947a5ac08d2778fa7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.18/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0b9a5003dd895377082604fb73384b0525b8167cdda906a2fe42a3a6667fbc57"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.18/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cb1675ea20361b96bde1a8a725ce8843a9f5a3b6465f5c716a0ee32cc6909a82"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
