class FabroNightly < Formula
  desc "Unified CLI for the Fabro AI framework (nightly channel)"
  homepage "https://fabro.sh"
  license "MIT"
  version "0.447.0-nightly.0"

  conflicts_with "fabro", because: "both install the fabro binary"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.447.0-nightly.0/fabro-aarch64-apple-darwin.tar.gz"
      sha256 "c32c1010d04b6f09d2a00d27298a4c9b5f05c5b7df76edd1bf6c57a3dc2222cd"
    end
  end

  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.447.0-nightly.0/fabro-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0db59b78981d3c0504dd340b68039b300c302dae7d97cb0446e9a77e784820db"
    end
    if Hardware::CPU.arm?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.447.0-nightly.0/fabro-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "325c734ef790b846e1cdf2add1514745de672de6c5428bbcb4e4098842b2d5e0"
    end
  end

  def install
    bin.install "fabro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fabro --version")
  end
end
