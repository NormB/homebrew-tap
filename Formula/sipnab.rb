class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.301"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.301/sipnab-0.5.301-aarch64-apple-darwin.tar.gz"
    sha256 "550ee30fadf82a876dfcab54445a286459e794f31046959249c5a0fedd547d81"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.301/sipnab-0.5.301-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8a0848f5fd6170f830cc5c5acc7610c5f0a04436d5c6e4df8b485e6a785fc5e"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.301/sipnab-0.5.301-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a726ddacfcee9fa9b27274d0b63e4f136a70a83c162794270737c2c95ae00209"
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
