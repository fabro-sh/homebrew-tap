class FabroNightly < Formula
  desc "Unified CLI for the Fabro AI framework (nightly channel)"
  homepage "https://fabro.sh"
  license "MIT"
  version "0.451.0-nightly.0"

  conflicts_with "fabro", because: "both install the fabro binary"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.451.0-nightly.0/fabro-aarch64-apple-darwin.tar.gz"
      sha256 "bdabf4708d4e1c20a954a31d75a47d3b6a3d7c6e2a3c8fe65ab7c2049b3bba7f"
    end
  end

  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.451.0-nightly.0/fabro-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f828b2ba168680993fc7493c64a77f16432a7be9edfbb5ecdc9a05cb33018c8"
    end
    if Hardware::CPU.arm?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.451.0-nightly.0/fabro-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cdc346b19af59b7a40df7dc14b69c867b8c88559dfd714541b9da4174c949849"
    end
  end

  def install
    bin.install "fabro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fabro --version")
  end
end
