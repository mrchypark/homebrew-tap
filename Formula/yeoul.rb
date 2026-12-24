class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.18.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.3/yeoul_0.18.3_darwin_arm64.tar.gz"
      sha256 "4ec392999a449371a1c4e14efd932a3662b971d70d34bd7679370bcc09194d65"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.3/yeoul_0.18.3_darwin_amd64.tar.gz"
      sha256 "d65bfa24f5ca6cb46087469896e90dac6d20cb3d52869af6d8368a5334cd77d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.3/yeoul_0.18.3_linux_arm64.tar.gz"
      sha256 "3e8e402af29268fd69f46817c341dd422e2df6c07009d1e0698f19459141e418"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.3/yeoul_0.18.3_linux_amd64.tar.gz"
      sha256 "ddfe17a548c4d125886a6d8090468b4c54a0902d27226ac3596f9fe6c66ddee6"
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
