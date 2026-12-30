class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "2.1.1"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.1.1/bt-macos-arm64.tar.gz"
      sha256 "02844b957e6be74deb4611083799a7c764f80c9019fa59919d91421930aa5de0"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.1.1/bt-macos-x64.tar.gz"
      sha256 "37d4093321603aa5e0d226ee3c679b8b8a1cffd1635a02e2d1a7c0a007ee2feb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.1.1/bt-linux-arm64.tar.gz"
      sha256 "3152a0102880ec3217ee51bb3efbfef940370df2b82a628e6a5949c4585f3a31"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.1.1/bt-linux-x64.tar.gz"
      sha256 "5c7ffe8ef018dbe2efb41bc1d12156cd10297d8fe869604779be344d5d7c327f"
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
