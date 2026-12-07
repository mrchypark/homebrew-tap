class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.15.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.15.1/yeoul_0.15.1_darwin_arm64.tar.gz"
      sha256 "9a54caf081931796c2abe2cde4386c7fff85a83320cd0c3b06c23ad216f436a9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.15.1/yeoul_0.15.1_darwin_amd64.tar.gz"
      sha256 "e782967d2768454af2cc92143a6812a484625b555d6f5bcd368234081de763cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.15.1/yeoul_0.15.1_linux_arm64.tar.gz"
      sha256 "47f9b2839f87f31356703fd99f20c976ae0f58717744959c04007eae24b3df11"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.15.1/yeoul_0.15.1_linux_amd64.tar.gz"
      sha256 "a9216b010a505c3fc359057fb4f6d3c3bd0966d63d8ce4f1be39aa729d5f2844"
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
