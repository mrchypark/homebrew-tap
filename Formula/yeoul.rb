class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.18.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.0/yeoul_0.18.0_darwin_arm64.tar.gz"
      sha256 "e62fed330b0bdc871ea979173e7cd39dc4683d0bec5151f9a7bab866770f82d8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.0/yeoul_0.18.0_darwin_amd64.tar.gz"
      sha256 "d472b480a574479bd4c2e1300e4ae972eb18e610a44daf5cd5f1fb9fe3d250cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.0/yeoul_0.18.0_linux_arm64.tar.gz"
      sha256 "a2c8d845a845f59e0343c9da766382a6d5e8297698299cdec2c9c4b686af2bb9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.0/yeoul_0.18.0_linux_amd64.tar.gz"
      sha256 "bf2a72ce53da4f4f33acd0a3c34eb7f53887b06a512e4646e3f6feebfd6c9859"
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
