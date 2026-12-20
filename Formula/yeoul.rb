class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.16.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.1/yeoul_0.16.1_darwin_arm64.tar.gz"
      sha256 "28f154b11ced33454077db91b535648df033ed1e67b2eccbf6b9a289cd37bade"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.1/yeoul_0.16.1_darwin_amd64.tar.gz"
      sha256 "ad7491e3802063a3fbe9c3bb4acdc27cc6cca12a8892e03ca123fbe91d614202"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.1/yeoul_0.16.1_linux_arm64.tar.gz"
      sha256 "34a459c4423f2a4966c940423a00d3da608406b37184bc3e246e80ed4e9a1735"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.1/yeoul_0.16.1_linux_amd64.tar.gz"
      sha256 "74cc04bed51989ba8eed0ef7e7e84ae5f1c6b23392a9761ca69fcc4057f849f4"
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
