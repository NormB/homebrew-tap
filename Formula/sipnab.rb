class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.294"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.294/sipnab-0.5.294-aarch64-apple-darwin.tar.gz"
    sha256 "57744f963433a21ae3e089a5b1bd76b40f5314900bbd74226ead671648abee6e"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.294/sipnab-0.5.294-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "52615816d77410a78dcf6139ddbb8f97d70add42a3bca29292e46a51a654e38b"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.294/sipnab-0.5.294-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e6428d532009699a6f07cba8277579d61fa89d411618d059672e677ed1e91b4"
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
