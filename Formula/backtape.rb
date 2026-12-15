class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.5.4"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.4/bt-macos-arm64.tar.gz"
      sha256 "137a538922fc34f8fe38081b48b7ec671408a6cfca8fa870c1edc4926f927bbf"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.4/bt-macos-x64.tar.gz"
      sha256 "d8ac2e3e72b35c0014173d11903d47b38b3fff52502dc27390ff2535cb15022a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.4/bt-linux-arm64.tar.gz"
      sha256 "ca0a2aa1aa085b720b30f0ae5f98ac339c3406f7da039fb28e684fc91d413b38"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.5.4/bt-linux-x64.tar.gz"
      sha256 "7ceaa6235388f8a3e62fb5017df2a26369d360b77bc0fff074b893da5d1304b4"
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
