class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.0"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.0/sipnab-0.6.0-aarch64-apple-darwin.tar.gz"
    sha256 "6d4c3c9c1e54541a98203b11f1bd6af570c314de438f0db643abebcf2b1732d3"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.0/sipnab-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e9a93837aeb1939638c96fc509fbb71dbd16be737659008411296db654b71e1"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.0/sipnab-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "faa67f15281154d48e8d5ab04b3589ec8d78b93c2205e75f5f103507b2b4adeb"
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
