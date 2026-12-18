class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.17"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.17/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "520f63515a68fc7fe039f3f42ca75326416bee572efb2435e8e46a5ca479a896"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.17/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "3d0f7966dfee4c5da70a249fac37224a850be983c46daf85f694cab614ca489e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.17/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e333de600dc7973b20e3f736a73d696caaea7d1d844c35364a273d0ba8c6faf"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.17/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1d4862716532874c7b5a5e7fd4c08eda0a163693fdda225ea4ac9bab5bf3664e"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
