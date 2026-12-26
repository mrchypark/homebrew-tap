class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.21.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.21.0/yeoul_0.21.0_darwin_arm64.tar.gz"
      sha256 "6a6fe04e8a3453402adda7c0b25f831fa1e05c0633f998acd8d0e3d71ec376c8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.21.0/yeoul_0.21.0_darwin_amd64.tar.gz"
      sha256 "64c3707c0f3505c5a10b2ed1ed0300f730bb2f7a4579422778b5e81658f17836"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.21.0/yeoul_0.21.0_linux_arm64.tar.gz"
      sha256 "f03746849b0b26d43047fd9e4b2b1f72c4d5037d103a22f66cc80e72aff269d3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.21.0/yeoul_0.21.0_linux_amd64.tar.gz"
      sha256 "cc027b8a474da98ea10c3eaf3cab91f658898403c3a1f314a6c4607322b3f2f2"
    end
  end

  def install
    bin.install "bin/yeoul", "bin/yeould"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/yeoul help")
    assert_match "Usage:", shell_output("#{bin}/yeould --help 2>&1")
  end
end
