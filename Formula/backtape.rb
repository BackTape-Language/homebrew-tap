class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.3.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.3.0/bt-macos-arm64.tar.gz"
      sha256 "21a4cd16aee7048c552da6500f49ece0dd84c0655b52231d1c616943b7f94a39"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.3.0/bt-macos-x64.tar.gz"
      sha256 "35e51d8b7b5feeff0540da01ba9d4538f22d747b8f2e6f6eda0621b4678c8c8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.3.0/bt-linux-arm64.tar.gz"
      sha256 "547f7f0aa8dd41d0fe7967dc5aaf53276eececc87cb0d56477c46081ab622df3"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.3.0/bt-linux-x64.tar.gz"
      sha256 "c1692a86d5dbb6a00add61216d0dae422df9172e5e2d247a1413eeaa2e4f74fa"
    end
  end

  def install
    bin.install "bt"
  end

  test do
    (testpath/"hi.bt").write "print! \"hi\"\n"
    assert_equal "hi\n", shell_output("#{bin}/bt run hi.bt")
  end
end
