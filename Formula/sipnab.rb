class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.9"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.9/sipnab-0.6.9-aarch64-apple-darwin.tar.gz"
    sha256 "38b57b7e9438c9bc331ad86f5da4b674365fa93b6e56458e1277b4264296fae5"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.9/sipnab-0.6.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42f45b2018ddfda4c8f361f9a5565a1ef0350e4d324749f9bb0e50b791ccd7a5"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.9/sipnab-0.6.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f9faa97ce3629ed5dbca9fbcfb2ca500363db8496b310f0562e5d35c74cfbe3"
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
