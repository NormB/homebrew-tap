class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.296"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.296/sipnab-0.5.296-aarch64-apple-darwin.tar.gz"
    sha256 "257eae267d35003f8dfb72f31e6c0e856b51ac0dfa7bca3abd8f0383dff14d69"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.296/sipnab-0.5.296-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3c138f7c7df98ee3bae903dfcb0d24c0d5a5ed730ee82c2dc7651d2be4cd118"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.296/sipnab-0.5.296-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3fdafdba1eff0d345cd54bdeedff40c6fd621d9b6bbea048508382ea52744a5a"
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
