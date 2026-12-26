class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.20.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.20.0/yeoul_0.20.0_darwin_arm64.tar.gz"
      sha256 "67474ac5eb7f63a09bbb4e0fa30dfc1ec4bc680f80c8ba8ef6ccaa4ffe176dc7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.20.0/yeoul_0.20.0_darwin_amd64.tar.gz"
      sha256 "99aa8e66989ae235778db39c1c25a11b68302066a1799d4a4ade8bef230d512f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.20.0/yeoul_0.20.0_linux_arm64.tar.gz"
      sha256 "9e0faff2ee4f1455290bfa4193cfc7feaa799f19c33f3bff6c6a94fdde746d77"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.20.0/yeoul_0.20.0_linux_amd64.tar.gz"
      sha256 "40d3e80e73a1fe9692398acb1dc04f92cea989c978e1a55ddf2776e52bca160a"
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
