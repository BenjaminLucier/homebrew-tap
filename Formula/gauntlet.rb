class Gauntlet < Formula
  desc "128 Rust practice problems, from knowing Rust to being fluent in it"
  homepage "https://github.com/BenjaminLucier/gauntlet"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.0/gauntlet-aarch64-apple-darwin.tar.gz"
      sha256 "dcb6d41cd9388db3c0a82da9d3e374b3d07a0d5aa17afbb76afaa58df4021904"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.0/gauntlet-x86_64-apple-darwin.tar.gz"
      sha256 "28464cd23b375ac2c4ab73ed2aa0f2d6e3a069aa97af8fbcd9ec76e4eadf8eb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.0/gauntlet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "48ae0526bb25fafb85e8388079c6200f9385c23d81fd0203d071364cb96a503c"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.0/gauntlet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a843c84764439e0c190669135e374091c58f6f20de66dcf788e6f2102a9b57db"
    end
  end

  def install
    bin.install "gauntlet"
  end

  def caveats
    <<~EOS
      gauntlet compiles your solutions with the Rust toolchain on your PATH,
      so it needs Rust 1.91 or later with clippy (https://rustup.rs):
        rustup component add clippy
      gauntlet says so when it starts if rustc is missing or too old.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gauntlet --version")
  end
end
