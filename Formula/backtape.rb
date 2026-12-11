class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.1.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.1.0/bt-macos-arm64.tar.gz"
      sha256 "3f60d2a64941d997e5fbf1e9eec0fc6f11439ab8ce0b314c5b60ae00f4263ad5"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.1.0/bt-macos-x64.tar.gz"
      sha256 "2cfcd134eb67dfeb122a4acef345dc8678233260fb173b885db93dc0f6b9862c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.1.0/bt-linux-arm64.tar.gz"
      sha256 "c797c9f1ff2d4a16526cf2f31136d1cd44c69c1e89375297e1da4682a8bc1a2f"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.1.0/bt-linux-x64.tar.gz"
      sha256 "916e510066cd081a39e0e29244a6b8f25f8d7d7bdb4b229316a5f8f3427ce50f"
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
