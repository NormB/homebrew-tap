class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.303"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.303/sipnab-0.5.303-aarch64-apple-darwin.tar.gz"
    sha256 "b88dc9b70b24b7f2fd359b3fe490526baea097702ccf819c1acd657bc6969204"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.303/sipnab-0.5.303-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42c453baf7e1efd8d1a8e97d5b7330acfbcad94ad38ac55f03f9e95ec45244cf"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.303/sipnab-0.5.303-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0cc48dc774f2f9dd5d26a8ba242caded13d1f4e3be9b00df6d3668c35faa007"
    end
  end

  def install
    bin.install "sipnab"
    man1.install "sipnab.1"
  end

  test do
    assert_match "sipnab", shell_output("#{bin}/sipnab --version")
  end
end
