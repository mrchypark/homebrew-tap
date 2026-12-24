class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.18.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.2/yeoul_0.18.2_darwin_arm64.tar.gz"
      sha256 "c5558c8fc40590697b5cdb48dc5b6b124d4b7665f52292c4b211bc61f2445fd6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.2/yeoul_0.18.2_darwin_amd64.tar.gz"
      sha256 "6f542cf52e37264a389e112800811d9a6564fe5eb95f5cbd6b83e9434ca62097"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.2/yeoul_0.18.2_linux_arm64.tar.gz"
      sha256 "bf65f1484f395b8e7dd77ff88bb74d06ab686ebb74bcd284c73ca58771a11115"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.18.2/yeoul_0.18.2_linux_amd64.tar.gz"
      sha256 "e4a7f7a37a41329d3f1b6dcfaaad4eeb26c1d72f5bd1e7dd2e195e27880e61d2"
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
