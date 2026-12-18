class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.13"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.13/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "0231b8cf34468ca1c45aa93ed05af98328ba82a55d7a29ca32e6ea10e8956898"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.13/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "e613b7bb03998d53ac19895896333e8e9438c1d3c7fc670ec7d4ce81ce37c570"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.13/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "77adcc3f5eda05c72c06f7eeddd2903aecba6bc8190d1cdeff13a5bf3ca59c02"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.13/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "628ed1f24e02e9a99a88f3c023e587456050c57fd140e55377dab94cb32ff894"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
