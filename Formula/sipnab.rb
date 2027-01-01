class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.8"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.8/sipnab-0.6.8-aarch64-apple-darwin.tar.gz"
    sha256 "f45b1ac257b587ec809bf97cb21f56048bf6cab0a2639217076184c820830acf"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.8/sipnab-0.6.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e08ccdfed80e5ff16d6e269d26cd61d38ba02b2a941dc824d854f67edeb32da"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.8/sipnab-0.6.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6225254f1f8955c1e31f0f09142aab917f7521bea9621677405a1b1b76fc5cf8"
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
