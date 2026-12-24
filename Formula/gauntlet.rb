class Gauntlet < Formula
  desc "128 Rust practice problems, from knowing Rust to being fluent in it"
  homepage "https://github.com/BenjaminLucier/gauntlet"
  version "0.2.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.3/gauntlet-aarch64-apple-darwin.tar.gz"
      sha256 "9b2cb8e8956184ddb3c15b07e3a47cbff5ed3c1fe6a376e5d85e626c275cd1f6"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.3/gauntlet-x86_64-apple-darwin.tar.gz"
      sha256 "e77cb12921d25e9002dfc033485a956d4e7ec6f246b2a5404237d94f98321263"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.3/gauntlet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bdce2f45a8e66e1782c7f264226ef7ccf28a4f2895badf50a3a00bfca4a5d5e2"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.3/gauntlet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "492d5f66e3f7ddfb1361c090320623eadcc959df02a713723afb72d40e5504bf"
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
