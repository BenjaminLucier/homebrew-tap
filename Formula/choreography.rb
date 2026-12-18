class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.10"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.10/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "d0f331945e1e3cd4e3c45daf6e246f352c70170df7e21f912224a58881efb6c9"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.10/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "a6794a1084a9f06116fb399ef7fafb42ea70fdd1419ff42e1c380c782cb8d62a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.10/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "800694a74ff09f412dfa4079a77f17674bb9a4cd337c028f59093c80f27c96f6"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.10/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7fcd33e4a73f7c1821778694b5503561bcdb0e37368a76e1f8d25f1038f8503b"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
