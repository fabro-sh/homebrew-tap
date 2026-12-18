class FabroNightly < Formula
  desc "Unified CLI for the Fabro AI framework (nightly channel)"
  homepage "https://fabro.sh"
  license "MIT"
  version "0.451.0-nightly.1"

  conflicts_with "fabro", because: "both install the fabro binary"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.451.0-nightly.1/fabro-aarch64-apple-darwin.tar.gz"
      sha256 "85def5b1c21132d79a117ab34f3e890836ca3e7db00d128d84a285405c01d0b7"
    end
  end

  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.451.0-nightly.1/fabro-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4bc67280e6cf4424b19bc26e29fcbb44cb0c06881f5433e9ba1182ea0812d094"
    end
    if Hardware::CPU.arm?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.451.0-nightly.1/fabro-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1588a71a514daf9d12cf22114da8ab87b2333815de3240356d480cf78ad77c5f"
    end
  end

  def install
    bin.install "fabro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fabro --version")
  end
end
