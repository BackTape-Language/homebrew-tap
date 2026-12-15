class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.5.2"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.2/bt-macos-arm64.tar.gz"
      sha256 "54cd2d223e3bd9b5296a61fac4108ffb7718f1ef84116d55f87dccdac5aacc1c"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.2/bt-macos-x64.tar.gz"
      sha256 "af32d83f13347d734b7b1e89fd7bcaa1c67b240b97ca747b6676c2019cd555c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.2/bt-linux-arm64.tar.gz"
      sha256 "e2c6c94443f80eb921b290e885ceea13a11b263ce892afaffc8867ada36ec8df"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.2/bt-linux-x64.tar.gz"
      sha256 "3c2fe6297959b49fa15a17ec3238fd708131eaf6c720e5018c8e4982fc17242f"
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
