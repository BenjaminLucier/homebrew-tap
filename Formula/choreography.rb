class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.14"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.14/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "5f2b3bd485157e69d3e0525b893fd4e1709be477fcc568e8a33db2949c97b917"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.14/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "1360c26a49b578da6d258ac4b4edebb04e26bbe7b41a0f6dc64dce94d4e67f47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.14/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c570c2813d26824192f71cba40d506a62370a188d847c41cb607fca578d7df7"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.14/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f95c948cf2bc7e1c06604597ef207f028716dbc100672d732cace4df43f1629d"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
