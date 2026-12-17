class Vcs < Formula
  desc "A local content-addressable version control system"
  homepage "https://github.com/BenjaminLucier/vcs"
  version "0.0.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/BenjaminLucier/vcs/releases/download/v0.0.3/vcs-aarch64-apple-darwin.tar.gz"
      sha256 "3bf284a15f67f16f942f004f732db58190be231b8e3ad241b667d09129855176"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/vcs/releases/download/v0.0.3/vcs-x86_64-apple-darwin.tar.gz"
      sha256 "3cf0ec8ce0926e66491d0e4f7e340f0790e73e1078b720e1a45c2ae83c8fb6c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BenjaminLucier/vcs/releases/download/v0.0.3/vcs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f9ed5dd681892869251a412d46c0713e9e257eb2a7fc430aa6cdf8a110918cf3"
    end
    on_intel do
      url "https://github.com/BenjaminLucier/vcs/releases/download/v0.0.3/vcs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d2effc276c73948c3dc68c9bf80bcff087c7dc024fa21fc413ce45f93f13eacc"
    end
  end

  def install
    bin.install "vcs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vcs --version")
  end
end
