class Pussy < Formula
  desc "Cautious cat: exact in a pipe, safe on a terminal"
  homepage "https://github.com/BenjaminLucier/pussy"
  version "0.0.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.2/pussy-aarch64-apple-darwin.tar.gz"
      sha256 "a6b1baeed5da27ba25dba7a100c9d83fada6cefbbbd26e4fa0de7696c52397c4"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.2/pussy-x86_64-apple-darwin.tar.gz"
      sha256 "3260ca0d4049d9e91dfd3044b7525ca3f5c9c3fb2f276846049fe071213e4994"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.2/pussy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c625af296f0a67da728dae0b15de53b1ad2dfb8f1e8e05dbf4db8fd1cb0872ab"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.2/pussy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6ea0fc11d017b7f7afc0cedc89e5b256f5709406f2aceb46f1abb1928d510ece"
    end
  end

  def install
    bin.install "pussy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pussy --version")
  end
end
