class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.16.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.2/yeoul_0.16.2_darwin_arm64.tar.gz"
      sha256 "0beb4a1d56a9bd4f1f5287afc9f4ac85c91be2bbe666b171ab75312aa87e7f89"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.2/yeoul_0.16.2_darwin_amd64.tar.gz"
      sha256 "4e2f15cd59791a7806b43415e2d0f8c42214a13a5d2604f2119056714e9e4434"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.2/yeoul_0.16.2_linux_arm64.tar.gz"
      sha256 "1c2765827274f76c09c4df36f9dbb4b7cde9bc68ba03869846f7bd854f9645d5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.2/yeoul_0.16.2_linux_amd64.tar.gz"
      sha256 "a94124d10afbfff404a57953010309ed093cca6d4ea3630e7f324e37a998b5cb"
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
