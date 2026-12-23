class Portwho < Formula
  desc "Identify TCP listeners and their Git worktrees"
  homepage "https://github.com/iarmankhan/portwho"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/iarmankhan/portwho/releases/download/v#{version}/portwho-#{version}-macos-arm64.tar.gz"
    sha256 "76ad3c040fbd8f403972b65cb0e1e46000dd876fcdb2ace8a257461979887c43"
  end

  on_linux do
    on_arm do
      url "https://github.com/iarmankhan/portwho/releases/download/v#{version}/portwho-#{version}-linux-arm64.tar.gz"
      sha256 "4c2f8cbe7913c232fda55b90c138e15a3ac11b46e06ce339f4f040ec730491e8"
    end
    on_intel do
      url "https://github.com/iarmankhan/portwho/releases/download/v#{version}/portwho-#{version}-linux-x86_64.tar.gz"
      sha256 "04bda089c3f6ba0c93953eb3c1b38eedc6b2eb74e46eb0209f0389c34b5915eb"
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
