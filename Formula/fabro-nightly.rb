class FabroNightly < Formula
  desc "Unified CLI for the Fabro AI framework (nightly channel)"
  homepage "https://fabro.sh"
  license "MIT"
  version "0.449.0-nightly.0"

  conflicts_with "fabro", because: "both install the fabro binary"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.449.0-nightly.0/fabro-aarch64-apple-darwin.tar.gz"
      sha256 "b696d463b110d83ad12effb17719783ce746409f226b580e2ee8149d92411299"
    end
  end

  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.449.0-nightly.0/fabro-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d88b4118fdcda20aa0a879672f740151aa5b50818285557848f6444b6404f9f8"
    end
    if Hardware::CPU.arm?
      url "https://github.com/fabro-sh/fabro/releases/download/v0.449.0-nightly.0/fabro-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f292458339efd99260fbfb24888932e435c7ca847ff778161852bafa91c4b11"
    end
  end

  def install
    bin.install "fabro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fabro --version")
  end
end
