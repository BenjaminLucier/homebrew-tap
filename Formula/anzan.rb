class Anzan < Formula
  desc "Terminal trainer for mental math"
  homepage "https://github.com/BenjaminLucier/anzan"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.4.0/anzan-aarch64-apple-darwin.tar.gz"
      sha256 "c5badab2eeac24aa3d4d1fab83009d909bca2e048baced0ca8b533cef81bf7ad"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.4.0/anzan-x86_64-apple-darwin.tar.gz"
      sha256 "340eb1deee1f561ee0492ea31c502d1699bfee2685d5f8d153b71b9bc2b2b37e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.4.0/anzan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cbb1a08d433d88e29ef6982784efa409ed093745a6fd940ad236ef1e6cddbb3e"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.4.0/anzan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c035de11cd7f64920bdd89fb4adc77d859094321a52efec9f1d84c21740f7758"
    end
  end

  def install
    bin.install "anzan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anzan --version")
  end
end
