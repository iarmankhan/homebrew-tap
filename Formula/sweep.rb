class Sweep < Formula
  desc "Browse disk use and quarantine developer artifacts with reversible moves"
  homepage "https://github.com/iarmankhan/sweep"
  version "0.2.0"
  license "GPL-3.0-only"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/iarmankhan/sweep/releases/download/v#{version}/sweep-#{version}-macos-arm64.tar.gz"
    sha256 "fc043cb03c0f9c4eef269531423d1f8b4ef4d92e60e432fb7768722d12ae590b"
  end

  on_linux do
    on_arm do
      url "https://github.com/iarmankhan/sweep/releases/download/v#{version}/sweep-#{version}-linux-arm64.tar.gz"
      sha256 "66a757f0adbbdc00aeffa28745ab22ce118347dac23ce35a040652d1f9d8d3bc"
    end
    on_intel do
      url "https://github.com/iarmankhan/sweep/releases/download/v#{version}/sweep-#{version}-linux-x86_64.tar.gz"
      sha256 "4310cb1492595188914242527fc040ff26d8e1e0ca5884abc27a136dabd70445"
    end
  end

  def install
    bin.install "sweep"
    doc.install Dir["*LICENSE*", "THIRD-PARTY*"]
  end

  test do
    (testpath/"Cargo.toml").write("")
    (testpath/"target/file").write("example")
    assert_match '"bytes":7', shell_output("#{bin}/sweep scan . --json")
    assert_path_exists testpath/"target/file"
  end
end
