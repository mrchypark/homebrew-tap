class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.16.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.3/yeoul_0.16.3_darwin_arm64.tar.gz"
      sha256 "0fa621369235d514fcfde7d40715b771de42109377813f3af6bcde5a167916c5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.3/yeoul_0.16.3_darwin_amd64.tar.gz"
      sha256 "0bda3e8969753b8e5b91ccde06376b99113bf05b09df16e3acc58e59c0b734d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.3/yeoul_0.16.3_linux_arm64.tar.gz"
      sha256 "f6d1034a0cdc3bc843d483dbede2e3491bdd1d01e030e267539d922a236406f4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.3/yeoul_0.16.3_linux_amd64.tar.gz"
      sha256 "139e633c5edd312bfb85d310b2c07dbe557d23a59060f5f46c4f8ec0ab16b29f"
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
