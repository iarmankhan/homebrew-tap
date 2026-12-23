class Portwho < Formula
  desc "Find and stop TCP listeners by port or Git worktree"
  homepage "https://github.com/iarmankhan/portwho"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/iarmankhan/portwho/releases/download/v#{version}/portwho-#{version}-macos-arm64.tar.gz"
    sha256 "0612563cb1f1db8d55cb7cc0da8372960bddada3a44dcf017a52f227bc9cace2"
  end

  on_linux do
    on_arm do
      url "https://github.com/iarmankhan/portwho/releases/download/v#{version}/portwho-#{version}-linux-arm64.tar.gz"
      sha256 "42ef9b16d3591226976fb0e17c3d7fcf36dc8cdc36d7d4e16cc4e8ff4ca616b1"
    end
    on_intel do
      url "https://github.com/iarmankhan/portwho/releases/download/v#{version}/portwho-#{version}-linux-x86_64.tar.gz"
      sha256 "894b8197cad51dd82fcccb8658f17903076055c6be711cf014727536ff2f5f38"
    end
  end

  def install
    bin.install "portwho"
    doc.install Dir["*LICENSE*", "THIRD-PARTY*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/portwho --version")
    assert_match "Usage", shell_output("#{bin}/portwho 0 2>&1", 2)
  end
end
