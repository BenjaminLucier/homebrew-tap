class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.11"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.11/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "bc5e0c78d4b681956920bfaa40b32f1bf35f95c9f38d846a4881795c3ad038d4"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.11/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "c98af3dccdb92cebc6ee7ec49ae37c537384f20cef16b845c96d8194b8df0c40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.11/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "760502133fa2b389e894c70d668c7f965b632f85f8d326464db6fea0f6fe602c"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.11/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c433bb89ba536bdb977c2790f5a16c4e07f5d7c4a73f374135d80fa6bdd842bc"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
