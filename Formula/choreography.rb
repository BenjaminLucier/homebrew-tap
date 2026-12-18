class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.5/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "1d9469b5b92073527144bab1390a57d9baa3444caf4347d7c8168a1bd938d1a6"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.5/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "d4506589263cc48a6182e92c17eeb2c5b98288812ee46ad9ae9c648e6ad2f2b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.5/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1cfa0782e6c591a96cbe767074cc23febdbe93f6b37a1df2232e390751a4f936"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.5/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "77c747973398dfe64a2cef6abd00bfee2d981f6accdfd838b6b59cd2498b43fa"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
