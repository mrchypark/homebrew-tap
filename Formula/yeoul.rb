class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.14.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.14.4/yeoul_0.14.4_darwin_arm64.tar.gz"
      sha256 "5ef7c4639b79ced55e079a9287bccfe77f032f6d7928fe1bda9dab31e80835fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.14.4/yeoul_0.14.4_darwin_amd64.tar.gz"
      sha256 "a5f653843855077361eb773c736762e1d78699ceebd7cd412c3d0a6bbbbcdcef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.14.4/yeoul_0.14.4_linux_arm64.tar.gz"
      sha256 "d4f060a73966c601b4a27f1e5cf04f21a6a90a16d889f093086752a9fee0dad9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.14.4/yeoul_0.14.4_linux_amd64.tar.gz"
      sha256 "537830c11ee683637d3f38f7ca0d82aead6101036723bdb59e4136f94f748117"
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
