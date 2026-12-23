class Loglens < Formula
  desc "Condense repeated build logs for coding agents"
  homepage "https://github.com/iarmankhan/loglens"
  version "0.1.0"
  license "MIT"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/iarmankhan/loglens/releases/download/v#{version}/loglens-#{version}-linux-arm64.tar.gz"
      sha256 "3252688d99d26ce93668ea69a6a3b882be8bb767447855000c7266efa981a30b"
    end
    on_intel do
      url "https://github.com/iarmankhan/loglens/releases/download/v#{version}/loglens-#{version}-linux-x86_64.tar.gz"
      sha256 "23ad586f5daf31ace61c89cf825466ec38feca3f035b81ca3848c3a06013a658"
    end
  end

  def install
    bin.install "loglens"
    doc.install Dir["*LICENSE*", "THIRD-PARTY*"]
  end

  test do
    assert_equal "2x error\n", pipe_output("#{bin}/loglens", "error\nerror\n", 0)
  end
end
