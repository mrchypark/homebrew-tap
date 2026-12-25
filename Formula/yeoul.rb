class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.19.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.19.0/yeoul_0.19.0_darwin_arm64.tar.gz"
      sha256 "4a85be6158c006e134c5bb9fb7b1d90380cb927954643fd54bf2fc9b81241ac9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.19.0/yeoul_0.19.0_darwin_amd64.tar.gz"
      sha256 "646aa51f4e00def311e7d1cc3a7d8d132b506fe76a3531ab7d7bf8267e761ff2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.19.0/yeoul_0.19.0_linux_arm64.tar.gz"
      sha256 "68442720906fa5652062a5c1ea2239967d8c74ecfa3c8647e075925e7ecf01a8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.19.0/yeoul_0.19.0_linux_amd64.tar.gz"
      sha256 "e1c73142e0a23cd1087eccf44dbd415ab7e997d94b0be6a6cb2efa0dcaa81566"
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
