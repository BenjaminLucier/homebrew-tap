class Vcs < Formula
  desc "A local content-addressable version control system"
  homepage "https://github.com/BenjaminLucier/vcs"
  version "0.0.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/vcs/releases/download/vcs-cli-v0.0.2/vcs-aarch64-apple-darwin.tar.gz"
      sha256 "def6b587abaa4bedd375a20a682c105ade85703618fbce51b17973d6817c5f8c"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/vcs/releases/download/vcs-cli-v0.0.2/vcs-x86_64-apple-darwin.tar.gz"
      sha256 "4f2a2ccd9c371f0bcd982d127ea0584a7b1fd7c4a3ee7f646eff2c6979ff38bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/vcs/releases/download/vcs-cli-v0.0.2/vcs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "893208e3b264581902e114d410ee4f8bf6616d97ea8a5565c09ed2429c48930a"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/vcs/releases/download/vcs-cli-v0.0.2/vcs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d065f87be907e808945ebb587a3ad02f083ff4b706e0ea6811529f59fde2328"
    end
  end

  def install
    bin.install "vcs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vcs --version")
  end
end
