class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.302"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.302/sipnab-0.5.302-aarch64-apple-darwin.tar.gz"
    sha256 "cacd8d573729142994dff5dad3b1446f98edd6148e214cdda4eecf2e47aa81f7"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.302/sipnab-0.5.302-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "60735f2efb8ebd34e036cb393c55f10aabbc83c235bfef143df9defbacd0d5b8"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.302/sipnab-0.5.302-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05f1bab853b3ae6aa54017cb92a73107ac5f54eec3c1ec1720612d0252182df6"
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
