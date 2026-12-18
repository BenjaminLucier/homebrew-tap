class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.9"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.9/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "8e868060011cf7067a28151d62d54b2e77aed4813806ce8ceb383936baf8471d"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.9/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "3dc42f7f4fb5ef265d30eb4a8f10a50738e23570d10d9a2c7bbecaf16e422fcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.9/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "502e79696e3f38a09abce688199de757b8f288a1816bc1d45cc712385849b322"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.9/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ef38bc09c71392c8e2d96517e56bae4ed0d985387756de3f9ac9c9232343cacc"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
