class Gauntlet < Formula
  desc "128 Rust practice problems, from knowing Rust to being fluent in it"
  homepage "https://github.com/BenjaminLucier/gauntlet"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.2/gauntlet-aarch64-apple-darwin.tar.gz"
      sha256 "9faeb874753e3d4c4e27f8d959da4604916693965fc36ded42b52dacc5dba0fb"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.2/gauntlet-x86_64-apple-darwin.tar.gz"
      sha256 "2ffb1c340e9a44a21463a8fd627a3d4f98b94dfce096acd266e5d7ab0f5c0681"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.2/gauntlet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a6d5b1e2675919b4229f62fd892a88e5a9bfc2b3e04d1a825d1e0a05b6b15a89"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.2/gauntlet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6d70a4c28609c350765432de9c0631d37462de7696eef5e3c3be39a07124bebf"
    end
  end

  def install
    bin.install "gauntlet"
  end

  def caveats
    <<~EOS
      gauntlet compiles your solutions with the Rust toolchain on your PATH,
      so it needs Rust 1.95 or later with clippy (https://rustup.rs):
        rustup component add clippy
      gauntlet says so when it starts if rustc is missing or too old.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gauntlet --version")
  end
end
