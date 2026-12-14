class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.4.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.4.0/bt-macos-arm64.tar.gz"
      sha256 "d8d17c2975d14cf5c1731dd49b310c9fcbbd5d85788ff3c5c7f7567b39a1554e"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.4.0/bt-macos-x64.tar.gz"
      sha256 "dde2f8e9b6297eac7e8766117cd4cba8a20ff57fe5f22a3205b85e39671174a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.4.0/bt-linux-arm64.tar.gz"
      sha256 "5be08b0d4f956c4ea1b3a865859765e6dc35d0fd446315b20fcc77e6d59b75c1"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.4.0/bt-linux-x64.tar.gz"
      sha256 "db113a0ce611990a527e31e8214c38cc98478868c9af78fdb14fc95e077788fd"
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
