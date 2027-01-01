class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.10"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.10/sipnab-0.6.10-aarch64-apple-darwin.tar.gz"
    sha256 "9df4a676f1c5542a270e45c4cdbb0fcd07e9968ab46b4366d1e1324f21bc8e14"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.10/sipnab-0.6.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1dd125b2b35e452afba147e8f2295612eaa52e70ef64eb88e2588c7ed4b922ac"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.10/sipnab-0.6.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11e902abad41aac53710ad8ce30ce90a7b53ecaf81a220df254b9e0651285882"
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
