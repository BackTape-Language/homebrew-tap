class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.5.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.0/bt-macos-arm64.tar.gz"
      sha256 "cf4b0e9245c80c7dda40d744fcc4bd41a95ab5ea400af54aaec6c3e8471d431f"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.0/bt-macos-x64.tar.gz"
      sha256 "cd5308ae5de84483d89c1fb886ab447295ff3a251cee1782ce51cf7be15d8cd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.0/bt-linux-arm64.tar.gz"
      sha256 "da8548d6db9b3384f6f6a67afbf4f6f4e8fcbffeb9afa82b4a0d95fb6929cceb"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.0/bt-linux-x64.tar.gz"
      sha256 "c82725bbc2b578a8ecc84adb9701231dbd1d7f12e1a181db757a54cc99546535"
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
