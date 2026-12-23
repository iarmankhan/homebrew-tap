class Sweep < Formula
  desc "Browse disk use and quarantine developer artifacts with reversible moves"
  homepage "https://github.com/iarmankhan/sweep"
  version "0.2.0"
  license "GPL-3.0-only"

  head do
    url "https://github.com/iarmankhan/sweep.git", branch: "main"

    on_linux do
      depends_on "llvm" => :build
    end

    resource "blood" do
      on_macos do
        url "https://github.com/anomalyco/blood/releases/download/v0.0.19/blood-0.0.19-macos-arm64.tar.gz"
        sha256 "7cbb55dae59d7224e2d1fb1c6a204a4d360105c258f7a8a0e463637ced922128"
      end

      on_linux do
        on_arm do
          url "https://github.com/anomalyco/blood/releases/download/v0.0.19/blood-0.0.19-linux-arm64.tar.gz"
          sha256 "248d179c4d42c238a05ab8508b5de2c9ee32782290532274e8056393e46d1e90"
        end
        on_intel do
          url "https://github.com/anomalyco/blood/releases/download/v0.0.19/blood-0.0.19-linux-x86_64.tar.gz"
          sha256 "1ed9c1a22f26a5de04901a0cd2ac4e5dc86fc74dc1151231d30cc01f88a1b9c8"
        end
      end
    end
  end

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
    if build.head?
      ENV["BLOOD_CPU"] = "generic"
      ENV.prepend_path "PATH", Formula["llvm"].opt_bin if OS.linux?
      resource("blood").stage do
        compiler = Pathname.pwd/"blood"
        cd buildpath do
          system compiler, "build", "--release", "-o", "sweep"
        end
        doc.install "LICENSE" => "BLOOD-LICENSE"
        doc.install "THIRD-PARTY-NOTICES.md", "UNICODE-LICENSE.txt"
      end
    end

    bin.install "sweep"
    doc.install Dir["*LICENSE*", "THIRD-PARTY*"]
    return unless build.head?

    %w[mo mole].each do |name|
      (libexec/"compat").install_symlink bin/"sweep" => name
    end
  end

  test do
    (testpath/"Cargo.toml").write("")
    (testpath/"target/file").write("example")
    assert_match '"bytes":7', shell_output("#{bin}/sweep scan . --json")
    assert_path_exists testpath/"target/file"
    if build.head?
      %w[mo mole].each do |name|
        assert_equal "../../bin/sweep", (libexec/"compat"/name).readlink.to_s
        assert_match '"bytes":7', shell_output("#{libexec}/compat/#{name} scan . --json")
      end
    end
  end
end
