class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.15"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.15/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "9b1200cc5208e096c139e18dddb09ddc2c766492e4435246ebf53cb32b0be810"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.15/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "b0499f368eb7142c4effbd344d7503fd2e2cba44343323f1b4d7112cdd7e54f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.15/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c378e54b65c3353c7b71e108b6b4dd2d5ed227540c406894aa2aeeb6ee876d3a"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.15/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7cdd9f2c368cbf14ee1c79d6d35dcfb5c0fbab958841114ce62f1fbfe3e59dc7"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
