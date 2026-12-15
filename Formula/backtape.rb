class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.5.3"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.3/bt-macos-arm64.tar.gz"
      sha256 "8c5eb89ded856abbe27ed67a5a165dffc251acce104d0ebc12b5c687d0895749"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.3/bt-macos-x64.tar.gz"
      sha256 "3e6497f1395cc25d33d4e05bcf783207d52b57188ef3e942dd7d2dead0a01033"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.3/bt-linux-arm64.tar.gz"
      sha256 "cb565e195244de1178b0f85983b4552de7572daad3f342fd8e690dd04de26af1"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.3/bt-linux-x64.tar.gz"
      sha256 "83d8c9836a090f301e606dc63ffa19341f773871ac136f5ab114183baf21eea2"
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
