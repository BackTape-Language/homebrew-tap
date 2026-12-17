class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "2.0.1"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.0.1/bt-macos-arm64.tar.gz"
      sha256 "9d2245bfec6660c006fc2bc77cd0e69451aacdba2ad8a289d99a1e451f28cc3c"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.0.1/bt-macos-x64.tar.gz"
      sha256 "dfad74dfe4d6eeec1f073513c7cdbb928c1d40231db70c8fe4def605ecdca471"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.0.1/bt-linux-arm64.tar.gz"
      sha256 "46a1e24a9d604afc7cf9a76197ca437b4c5292bab86cb4670685a701256739e2"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.0.1/bt-linux-x64.tar.gz"
      sha256 "a57cce9dfdac63dbb04db1550622bb16c85d71760ab98517538b963c50d1dd5d"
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
