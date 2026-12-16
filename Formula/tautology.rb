class Tautology < Formula
  desc "The tautology.dev CLI"
  homepage "https://tautology.dev"
  version "0.0.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/tautology/releases/download/v0.0.1/tautology-aarch64-apple-darwin.tar.gz"
      sha256 "a5ca6217dc6d19e1b22a4ab6078754b78cd3ab5cfb13f073b3b6a06e426182d3"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/tautology/releases/download/v0.0.1/tautology-x86_64-apple-darwin.tar.gz"
      sha256 "411106298892a7cadde6a8eb205439c13f6bc7f7d0dd4b719b35ad7330fccb1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/tautology/releases/download/v0.0.1/tautology-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2895224104682dd3f2788c80b72981493217e04ff2a2703e64ceddd9415de850"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/tautology/releases/download/v0.0.1/tautology-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cace3c86eeed7a16e1d86717fe403a55ec15e1532fc17dbe7774b41ee83c7794"
    end
  end

  def install
    bin.install "tautology"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tautology --version")
  end
end
