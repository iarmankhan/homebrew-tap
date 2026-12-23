class Bhead < Formula
  desc "Preview lines or bytes from files and streams with a GNU-compatible head"
  homepage "https://github.com/iarmankhan/bhead"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/iarmankhan/bhead/releases/download/v#{version}/bhead-#{version}-macos-arm64.tar.gz"
    sha256 "0ad7243245edb6a58bba11ec342ecf0e07d4a7da2da9c3131722024880be4a0d"
  end

  on_linux do
    on_arm do
      url "https://github.com/iarmankhan/bhead/releases/download/v#{version}/bhead-#{version}-linux-arm64.tar.gz"
      sha256 "a48f8428b8ea62fd01ef83ccc0065a3817e42d5c00e749f739311b1b3c22a37c"
    end
    on_intel do
      url "https://github.com/iarmankhan/bhead/releases/download/v#{version}/bhead-#{version}-linux-x86_64.tar.gz"
      sha256 "4b20a2ac904a397c35eb001fa9f99eab32f067be0d874691b8de751f91ad9276"
    end
  end

  def install
    bin.install "bhead"
    doc.install Dir["*LICENSE*", "*copyright", "LGPL*", "libc-version", "THIRD-PARTY*"]
  end

  test do
    (testpath/"input").write("one\ntwo\nthree\n")
    assert_equal "one\ntwo\n", shell_output("#{bin}/bhead -n -1 input")
    assert_equal "one", pipe_output("#{bin}/bhead -c3", "one\ntwo\n", 0)
  end
end
