class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "2.1.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.1.0/bt-macos-arm64.tar.gz"
      sha256 "8ed2268566d72da134365fc9e9507545c7d0e99a2c84f5ceef1949917d7b82cd"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.1.0/bt-macos-x64.tar.gz"
      sha256 "24416c872e49ee7945af931fb2494871c1a7e4feffe0bd1f3e3d46f71db90c05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.1.0/bt-linux-arm64.tar.gz"
      sha256 "0a8c7db52adbddd026632e7e905809288a8a641d25419466088efaa162baf93e"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v2.1.0/bt-linux-x64.tar.gz"
      sha256 "2c5eaf3aa1fe7eda45cdaa71cf406ec68b0d183e09b782fe6d8051f3b7217a10"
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
