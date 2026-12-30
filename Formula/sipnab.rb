class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.5"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.5/sipnab-0.6.5-aarch64-apple-darwin.tar.gz"
    sha256 "0b151c7815d0230abca2d292526cd7d212c67c64a00192a88aba9b1c366e4a6b"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.5/sipnab-0.6.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b9ffcdee45156e0b542020cf0c5b03fc202522e4a79446ada721279821f2c17"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.5/sipnab-0.6.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3499671639f9afc84ef00e9f7eaf87805c24d2dcb50d7e04cf061803f903afc"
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
