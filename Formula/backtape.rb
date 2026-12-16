class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.7.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.7.0/bt-macos-arm64.tar.gz"
      sha256 "5919b832700b3c6a954e5115679f033a92abbef963b44c972b0c57cbb0b8cd48"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.7.0/bt-macos-x64.tar.gz"
      sha256 "d7433984215e8923d75af0952c1819830909cca66e27823115c16a255512d50a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.7.0/bt-linux-arm64.tar.gz"
      sha256 "4e5e65dba5bd563c5c71ba5b77b9f8fec108841ff8d04258c52342e9176583e3"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.7.0/bt-linux-x64.tar.gz"
      sha256 "19df0cd0f59c069ccf4fd06772a7d34e32d3ba127b08d6bdbb0532cda899a73e"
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
