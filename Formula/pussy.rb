class Pussy < Formula
  desc "Cautious cat: exact in a pipe, safe on a terminal"
  homepage "https://github.com/BenjaminLucier/pussy"
  version "0.0.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.4/pussy-aarch64-apple-darwin.tar.gz"
      sha256 "12ebfca0f8925a8023cdb9e20f723d6a913b01301f5bf30d31181362089fefc4"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.4/pussy-x86_64-apple-darwin.tar.gz"
      sha256 "7e3937762853d7e9dbd7cc1bce13b0d48d515a396760cfb6c9a3c6e57929ff86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.4/pussy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8d2a15e9feaa89cb85931ab59919063160836a8ad64bf3fd9016f61d7f990523"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pussy/releases/download/v0.0.4/pussy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5490cd98af2475f3ca5b8704a1ea5851b37fd67e0e1061f34278b728479471e4"
    end
  end

  def install
    bin.install "pussy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pussy --version")
  end
end
