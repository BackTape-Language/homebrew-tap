class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.6.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.6.0/bt-macos-arm64.tar.gz"
      sha256 "87db692fbdded0cf3fd6779e270305d6bddbfabe297de441fcd57cacbec5abf5"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.6.0/bt-macos-x64.tar.gz"
      sha256 "d819f868b0e27ea274e0957a017b650192bd49410160a5938f476e596c048e1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.6.0/bt-linux-arm64.tar.gz"
      sha256 "1b0eb3816a21183c6db0d2399653ff5c21c7728cf10e5746dad3c27cb3f91b2e"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.6.0/bt-linux-x64.tar.gz"
      sha256 "3fa5925db1f85458dd7520be8d6f3ab4bc231756666ea419dafab39dcadf5ab8"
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
