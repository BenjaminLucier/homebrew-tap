class Gauntlet < Formula
  desc "128 Rust practice problems, from knowing Rust to being fluent in it"
  homepage "https://github.com/BenjaminLucier/gauntlet"
  version "0.2.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.4/gauntlet-aarch64-apple-darwin.tar.gz"
      sha256 "fc48ba6f08309c6db70a959e787434c18274a4d0678f61479e8f008c5d2f8e13"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.4/gauntlet-x86_64-apple-darwin.tar.gz"
      sha256 "ff0d49ac4ad3e2f46310323f4c9075a23193315e5c4a0573a41ef45f1c0e8f55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.4/gauntlet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d85f375f06c9f370651ab660ab41a5d3175e937aeff1d50a83fe9d9ccab1e29c"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/gauntlet/releases/download/v0.2.4/gauntlet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11ed775243387d1facc7013a42506558681af277983c86aca4f2321ccf63ad09"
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
