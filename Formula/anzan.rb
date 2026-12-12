class Anzan < Formula
  desc "Terminal trainer for mental math"
  homepage "https://github.com/BenjaminLucier/anzan"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.3.0/anzan-aarch64-apple-darwin.tar.gz"
      sha256 "4dfd6644afa41d6974b441f31f335eeab5ae0cc055661ee752543e1d9baf04be"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.3.0/anzan-x86_64-apple-darwin.tar.gz"
      sha256 "802e74973f72457adc9794815e32fc5f699fade4ea62060d1fa006a8dcb7aad2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.3.0/anzan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "700f422bb779eedcb2fc379d367bd28336debb9163c4bfac7b53e45acc98e768"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/anzan/releases/download/v0.3.0/anzan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "470ec9cc2a79233804cd437b14abac0c6990c8a0b02bfe95d090f474f020a4de"
    end
  end

  def install
    bin.install "anzan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anzan --version")
  end
end
