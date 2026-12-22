class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.18"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.18/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "48996c35542db1437701d52de539d165695e731d5a12e32729ec15da8a4fff15"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.18/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "2c26e9958874977f8081cf92e1ed6edcd1f618742ff274a479cffca0e082f2fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.18/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "02d206979e1c90d5e2058d4d22ab96e5567a41d1b95400ed7c4908f756c7485e"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.18/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "65ec001c553ab3e938cb9dd773d552016cb0a8291e8fce4ac4a34ce8e984c966"
    end
  end

  def install
    bin.install "choreography"
  end

  service do
    run [opt_bin/"choreography", "serve", "--service"]
    keep_alive true
    log_path var/"log/choreography.log"
    error_log_path var/"log/choreography.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
