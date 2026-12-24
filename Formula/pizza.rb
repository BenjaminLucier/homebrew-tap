class Pizza < Formula
  desc "Order pizza from your terminal"
  homepage "https://github.com/BenjaminLucier/pizza"
  version "0.1.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.4/pizza-aarch64-apple-darwin.tar.gz"
      sha256 "ce671d2ad3bb3d3cdc08c149326f1ce9c0668828257b75b574795e96eef264a6"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.4/pizza-x86_64-apple-darwin.tar.gz"
      sha256 "3210dce9140ade76c41370339e3b669a56a60f85721ff969b16fe626f8e1b628"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.4/pizza-aarch64-unknown-linux-musl.tar.gz"
      sha256 "acb65bbf0bae6e280ae81536d4eafe6f7028183c203406c36a8c53e7706931ae"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/pizza/releases/download/v0.1.4/pizza-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63dfa2ea50b0e71bc7b1cd16f93aaed04471b0ec57d2e8d3b21bd26db8cc117a"
    end
  end

  def install
    bin.install "pizza"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pizza --version")
  end
end
