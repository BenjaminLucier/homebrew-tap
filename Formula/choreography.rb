class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.12"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.12/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "9cfcc46f687c5f53ca079a3af26b7a410eeae610a12121e531d6c185a4be758d"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.12/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "40c5962afe9696603dd476f137a300386b0f9f249c1d1f5ee012781ff29f3664"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.12/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "11d5fedc73faa53c1aa8041a97f1d89e5fb1303c3fc399807cc502764f0d48eb"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.12/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f82af367880512b2575019f318c6d891f22e693ecf0e81c1f0d3720e7b4eee6f"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
