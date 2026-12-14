class Backtape < Formula
  desc "Small compiled language that can be decompiled back into itself"
  homepage "https://github.com/BackTape-Language/backtape"
  version "1.2.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.2.0/bt-macos-arm64.tar.gz"
      sha256 "f1cd0cd68b4098106f21b3d1edfda80a014509fb9e6126bcf4dd8ec4ec745bf6"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.2.0/bt-macos-x64.tar.gz"
      sha256 "19af253e97ca3b615f1b951f18b86cbbe907f62ef36b58cae4e61d268f83b62d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.2.0/bt-linux-arm64.tar.gz"
      sha256 "c981f1281ccbe41cfea340da8b7f0a75fb9f1d6cf0e612ea8a06c9ad79d121b8"
    end
    on_intel do
      url "https://github.com/BackTape-Language/backtape/releases/download/v1.2.0/bt-linux-x64.tar.gz"
      sha256 "855bee39efc0d704d8c1fbb6491c4232d1aa6fca6f54a256089eee3548948a30"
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
