class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.3/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "a51bf734ea33a364242e219b7601f4134f8f37ec0ef82a2763dc1ffb6135a562"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.3/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "71c7a552b4a66cdb9e0f4c334e14f9bdd60d92957b1968a511384eeb21dff649"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.3/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2d7b04ba8949e77a5116b9710ee8dfec9a994bfc87abdee433419c6cf590f9b9"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.3/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0757ec0c7b654d8352f17e2bddb3525a26349d2522b9d2cdbd8d0a09a6ac193e"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
