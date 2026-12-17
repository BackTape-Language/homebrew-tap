class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.8.1"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.8.1/bt-macos-arm64.tar.gz"
      sha256 "bd58861baa2fcf35cc8f921265fc30e758449e780d2bd65c52964979dc31ac12"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.8.1/bt-macos-x64.tar.gz"
      sha256 "dcd201c65aa182bc805088093d1b6a391c5a032e7394e5dc80acbdd94e3c4cdc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.8.1/bt-linux-arm64.tar.gz"
      sha256 "fee91531efe84ac7fe3a898e7f6860c64498bac3116a961da0bdab8601b6151f"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.8.1/bt-linux-x64.tar.gz"
      sha256 "eb22764df133e076d649048b2ec6487c23caa5515bccc7af5751a6743c709673"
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
