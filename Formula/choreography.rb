class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.7/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "56104f5bdb008956376fa551c244b9451583457e67f5ce89bc580107dbe58492"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.7/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "34902a0628ce5d2c9f5344d30a36a95bdd284f0868284a318986e5915a934937"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.7/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e9ee30c905ec863deb83eb7b220590f70f2b9711d489fcd5281836236c5777da"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.7/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1ae20bdc167b5429619665b6d63edb43c74ef1b735582ddd1eb14e3ec8ce083"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
