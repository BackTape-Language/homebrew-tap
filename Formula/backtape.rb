class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.8.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.8.0/bt-macos-arm64.tar.gz"
      sha256 "123f27bcd32c11ff7870becf115f0671ec7d8d442d5f2439df5b0c8e2b6afac4"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.8.0/bt-macos-x64.tar.gz"
      sha256 "6cb403910534cebac232f6f754cfaf28b515350d394eb7693549251821e585fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.8.0/bt-linux-arm64.tar.gz"
      sha256 "e456457c31ba9df2756bfba9aab13bbeb9b3320b15e8a094910fa5e5c18eb538"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.8.0/bt-linux-x64.tar.gz"
      sha256 "ee94972aa87cb13a52a450c17afc752953f482eacbb1d28aedb4c0786ad43c6c"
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
