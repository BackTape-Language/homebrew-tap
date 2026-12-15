class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.5.1"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.1/bt-macos-arm64.tar.gz"
      sha256 "dab0a03b628114acf78c13dbec6e53ec4bced265cda910be714e51b7d79cbade"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.1/bt-macos-x64.tar.gz"
      sha256 "a78d82bb726adacf19bc1bd1aa3388089b34bc66d93113cec90afc9505c32301"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.1/bt-linux-arm64.tar.gz"
      sha256 "7a4b876b03ae17a753b9e0ddbf5c86d50092609f0c3b018b35b2e3f77fadc5be"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.1/bt-linux-x64.tar.gz"
      sha256 "c0432bd9084d762413c3ef109c04a10961f07ecfd7f406a7fb193b83e4a8660f"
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
