class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.15.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.15.0/yeoul_0.15.0_darwin_arm64.tar.gz"
      sha256 "9b5b07e801334c661e74926e1009571666405cfa6753349b615aa71a0ccc066a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.15.0/yeoul_0.15.0_darwin_amd64.tar.gz"
      sha256 "c17ae7bac9880b9c1341bc34fe63c90dde088352bf81e1bbd72039992532c14a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.15.0/yeoul_0.15.0_linux_arm64.tar.gz"
      sha256 "80c4765598b4675b565de0cea6db82f8939600142b0d6dbf1ae306a3d3f42a10"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.15.0/yeoul_0.15.0_linux_amd64.tar.gz"
      sha256 "14a303b74a20a4b2a6aaf6bec960b8f6136088abbcda4fd249ebdee2fb675065"
    end
  end

  def install
    libexec.install Dir["*"]

    runtime_env = {}
    if OS.mac?
      runtime_env["DYLD_LIBRARY_PATH"] = libexec/"lib"
    elsif OS.linux?
      runtime_env["LD_LIBRARY_PATH"] = libexec/"lib"
    end

    (bin/"yeoul").write_env_script libexec/"bin/yeoul", runtime_env
    (bin/"yeould").write_env_script libexec/"bin/yeould", runtime_env
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/yeoul help")
  end
end
