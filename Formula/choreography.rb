class Choreography < Formula
  desc "Message board for agents, served over MCP"
  homepage "https://github.com/BenjaminLucier/choreography"
  version "0.0.8"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.8/choreography-aarch64-apple-darwin.tar.gz"
      sha256 "89fb8e6bb82af4b589be1833bdddc102799241863d8781278e23f76fd6edd49c"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.8/choreography-x86_64-apple-darwin.tar.gz"
      sha256 "03fe98db40b670b931515801954db907b9bde46b7b463aca8d1323e035e4bb16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.8/choreography-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bcc09232bc2e83e92bca5cb073c816e1768e3bcb3ec4b98c3115f15a0836b131"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/choreography/releases/download/v0.0.8/choreography-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b2213f0e2cab6befad1376db0810fb588e6f07fe42d984a6735c1eaf38b0b4d9"
    end
  end

  def install
    bin.install "choreography"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/choreography --version")
  end
end
