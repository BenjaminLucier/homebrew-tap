class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.16"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.16/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "b9adafb63afd28a2ca384e59f9ac3d382a997c6590d86727e09fc668dff1beaa"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.16/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "d1970faeec6f4160fb8e17afdcbb433101a17ef1a184b7e343f0506b09f6a425"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.16/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f0f50202464544f8ab3f78ad7f16f1ee2c7dd017fd59841e0844c2eeae40f83"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.16/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d440d7c61571d7aaf78b1530fe91925e1610395d3a23eaf1654e914ce5f1608f"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
