class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.295"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.295/sipnab-0.5.295-aarch64-apple-darwin.tar.gz"
    sha256 "605bd9a0b16987c94c53b6b286b64138a2ffb00bde015582e7bba14f9073a120"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.295/sipnab-0.5.295-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c20aef58616f82cbefd65dff5e389144ad80b523ee7bcfe2fcb37822ad2668a"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.295/sipnab-0.5.295-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e87cdd54c72b1abc800b159dc63bff6f7bf3b44eacf3c6ebb9a1e99659db19fa"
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
