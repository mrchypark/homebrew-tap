class Yeoul < Formula
  desc "Local-first temporal graph memory engine"
  homepage "https://github.com/mrchypark/yeoul"
  version "0.16.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.0/yeoul_0.16.0_darwin_arm64.tar.gz"
      sha256 "fe1e9a1c68a8ccc70a4af06e60ac1f0ca0a0142b67a98ce83b41d1a3b598c9d7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.0/yeoul_0.16.0_darwin_amd64.tar.gz"
      sha256 "71cb1e9eeeb5d7fdeb0c3c3d16e5a4da41ecff5cd4f1cea84b1645deda37830b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.0/yeoul_0.16.0_linux_arm64.tar.gz"
      sha256 "e366a811206be41a073a33e667b70b2e6313dfd1781fa020259f223c7c9f7164"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mrchypark/yeoul/releases/download/v0.16.0/yeoul_0.16.0_linux_amd64.tar.gz"
      sha256 "831ff5479140da8c60dbae2158a91f49ee2303a3af0b1b9cd825fa7a67f91bf4"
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
