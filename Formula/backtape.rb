class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.0.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.0.0/bt-macos-arm64.tar.gz"
      sha256 "83169f47692a0ea2a5c44fa050a9279817ea88b88e8cf258170a4a893c108f73"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.0.0/bt-macos-x64.tar.gz"
      sha256 "4f815a8cf9a2ac2f7f9c0752a39cf8d2194db739ccf11f793ecdabec23ab8bfe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.0.0/bt-linux-arm64.tar.gz"
      sha256 "a86a0e90250f5846e6d53a897cbbd8206bbf1ecdd519fedda603a01f47a7f741"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.0.0/bt-linux-x64.tar.gz"
      sha256 "96fc6388a67d1a9d240d75d2daa0787668139b41746a79ed3a025da8ed3a14c6"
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
