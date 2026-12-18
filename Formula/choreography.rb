class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.6/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "3a3ae11f192225b8cc4d9bb7607e87393415e1680220908dd992abb16b5b5240"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.6/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "cee4f7d7410ffbd422965b0515a44ce740cc7f3f6f6780228f6f6fbecb876e0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.6/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e0409fb558c5085ea833d209f8af0244d1ec881da35b8c812018fbe675472955"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.6/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b5d98781b0b67e2db16742bffa7b4bcb3cd7d8f5a35c287886a82beccf84f54c"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
