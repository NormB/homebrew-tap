class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.11"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.11/sipnab-0.6.11-aarch64-apple-darwin.tar.gz"
    sha256 "6d4001ee34dc2b26f831e0b3b0495e2f0dc42c0db1a9a3749c15eb584d8b8cb9"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.11/sipnab-0.6.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21447d5e23561d47219ff18ef9ad7cfc448f2c856f0b9948303b2c3656d7aa4c"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.11/sipnab-0.6.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f2afd2ca188dca266b97e5f0ed386709ab25fc8af1ed962b4f48ed9c6e92cab"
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
