class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.18.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.1/yeoul_0.18.1_darwin_arm64.tar.gz"
      sha256 "d3c46b3ae1a0c0e06c2afe9a3a4f6677c1bf40acf8c5cbba93bc7ac0d3086280"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.1/yeoul_0.18.1_darwin_amd64.tar.gz"
      sha256 "2f9da921337f0f82bae27ff013a121094118d568bf2b2e6ec21f310f1459fc47"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.1/yeoul_0.18.1_linux_arm64.tar.gz"
      sha256 "c01c1ddda3f1e00cfa0f038e2be8ed94646788f8c38b82c81a95de2e6d4977ff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.1/yeoul_0.18.1_linux_amd64.tar.gz"
      sha256 "7ac96c5b06202f6f93ef91b92362cd2f29d654794ce745423201a872b666490d"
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
