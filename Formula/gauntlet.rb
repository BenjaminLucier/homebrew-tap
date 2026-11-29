class Gauntlet < Formula
  desc "128 Rust practice problems, from knowing Rust to being fluent in it"
  homepage "https://github.com/BenjaminLucier/gauntlet"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.1.3/gauntlet-aarch64-apple-darwin.tar.gz"
      sha256 "66c690a9a7b22dc986158f1c02b832a8bfcb3056be408fb9c7269246644b9eab"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.1.3/gauntlet-x86_64-apple-darwin.tar.gz"
      sha256 "b4d393caa8fd797ef78a1bfbe3efad658a43402463169ff77e00e4003e2c804b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.1.3/gauntlet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ef106cac5fb9377ea1154b6285f067c3607ce7ac6e63360dfa2a11dfbe0a5596"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.1.3/gauntlet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4d9766499645518f6515048088f46f070253bc1faf91443efdf0ad8d9fda1b3"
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
