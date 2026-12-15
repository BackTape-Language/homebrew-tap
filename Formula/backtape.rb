class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.5.5"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.5/bt-macos-arm64.tar.gz"
      sha256 "26a40d76926ff704a9dc0756fee8562a598c674ccf429f55416c092c77a35e23"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.5/bt-macos-x64.tar.gz"
      sha256 "ff8a2de18a2506b5f9bc0087825888b0d33bfac0e265876b214fd62df7f0d1e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.5/bt-linux-arm64.tar.gz"
      sha256 "1a64b613b3ab662f805aca85e0d6ad74fd87c847378cc705637dfe7b4aec1833"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.5/bt-linux-x64.tar.gz"
      sha256 "d4aac41ec6f9a4f5cfa5579c00bc70a6d6a89c8c6bcca19d3e221e0464fd3bbd"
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
