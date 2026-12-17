class Incognito < Formula
  desc "Detect and redact personal data in text"
  homepage "https://github.com/BenjaminLucier/incognito"
  version "0.0.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.5/incognito-aarch64-apple-darwin.tar.gz"
      sha256 "e03222a2f299c588436b055f3aa570f973f42101dea7a94ec581199815696a1d"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.5/incognito-x86_64-apple-darwin.tar.gz"
      sha256 "d028a1f8bcf9de797a41ddfabd3cd623eb440798b75cdb728786d4d874853fd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.5/incognito-aarch64-unknown-linux-musl.tar.gz"
      sha256 "07ad2f304f0554e4b10c70ec34163fa45411f70190815fae3c3feec95caa453c"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/incognito/releases/download/v0.0.5/incognito-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f4c8c0c2086ac9909526aaa9a8fc7c5ab037ca28f713a809e9e2e3c96f980763"
    end
  end

  def install
    bin.install "incognito"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/incognito --version")
  end
end
