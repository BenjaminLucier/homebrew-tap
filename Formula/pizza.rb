class Pizza < Formula
  desc "Order pizza from your terminal"
  homepage "https://github.com/BenjaminLucier/pizza"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.2/pizza-aarch64-apple-darwin.tar.gz"
      sha256 "2bd5bbb26a03128fb3e14b225907a8d38ff9bb6e7b0064aadf421db4ed83c71c"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.2/pizza-x86_64-apple-darwin.tar.gz"
      sha256 "ddb1f966c99254e0fd2a4f4bf0f4bf6742986756a5e07e9c8a24ab01da07f1cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.2/pizza-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b21a73fad9e25a71e42717c8faeb2d88fb054e67cbaedb12822be61a139b9b61"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.2/pizza-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c3b9e814fce072cb59839e8ffcc88b1b7e37bf4532975ab0a3ae6ffcd22dc68a"
    end
  end

  def install
    bin.install "pizza"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pizza --version")
  end
end
