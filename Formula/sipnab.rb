class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.6"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.6/sipnab-0.6.6-aarch64-apple-darwin.tar.gz"
    sha256 "4aaf695c916985c1a56580526080913de10b600e124ab3842b084a21a3f244e4"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.6/sipnab-0.6.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "292e9f24dc5c8a441ca3910c6da40fda8dac7ec0d438d6e4873b065c80eea6c3"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.6/sipnab-0.6.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64361522fe89c5ac3ef720292ce4edb78480caf22d43160d1f280f724b225a16"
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
