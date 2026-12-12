class Gauntlet < Formula
  desc "128 Rust practice problems, from knowing Rust to being fluent in it"
  homepage "https://github.com/BenjaminLucier/gauntlet"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.1/gauntlet-aarch64-apple-darwin.tar.gz"
      sha256 "d1023c5e9a825755b88c2a124bffe595cf3c7cff6dcb5f27b9e87b4333175178"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.1/gauntlet-x86_64-apple-darwin.tar.gz"
      sha256 "e3a29dd98b44bb1690b606ed6c2cf28e5af650e87a9ead53fe474b43f6b4a39e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.1/gauntlet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c06da0deadaf36dcea1dafd40318abe2590e06c878f207dafbb69d9780ec0242"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.1/gauntlet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3bb1c1893ae8d95bdbfe95d38a3386840876892c2777b036798fe694bfe15ceb"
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
