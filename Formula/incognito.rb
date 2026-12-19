class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.17"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.17/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "2c5ebae6f8d90df0130f37cc76847750e6151b2f75794cd3b090c76a48a37a02"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.17/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "45646b50bce2f5349388dd052178e8cfac67fe9d4fefe66a4305c5ebbb4c8fcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.17/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c47f1c832e46cad5fbf0126991cca091d269412a8573cf47c6618f73ae34cc40"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.17/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa8c04ace87b54d4f33cdbafe9f469f0a5e6235a0f37d794b9b5eb1b3bac7824"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
