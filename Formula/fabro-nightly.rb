class FabroNightly < Formula
  desc "Unified CLI for the Fabro AI framework (nightly channel)"
  homepage "https://fabro.sh"
  license "MIT"
  version "0.449.0-nightly.1"

  conflicts_with "fabro", because: "both install the fabro binary"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.449.0-nightly.1/fabro-aarch64-apple-darwin.tar.gz"
      sha256 "08814a4a4129c5dc89e12dee35c3e51a35773519e479c273bf5b754fab13a920"
    end
  end

  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.449.0-nightly.1/fabro-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4fdefd82158ee2be03a32502a0fca0d0bc7eb6fde409ccacb2d5984c0128f94b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.449.0-nightly.1/fabro-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fd10f9e4f683d517f7656486137eee256a74d1260a48704a271a9cde57e9eabd"
    end
  end

  def install
    bin.install "fabro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fabro --version")
  end
end
