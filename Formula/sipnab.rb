class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.3"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.3/sipnab-0.6.3-aarch64-apple-darwin.tar.gz"
    sha256 "d28c9a7a3956f689f90d2ca916c15455a561694cee2815663687899f758c7c27"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.3/sipnab-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f33781c3431b926ef4422ab0d1b3fc7d7b6eb7ecfb9edb72085e7c7b7cf8a5de"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.3/sipnab-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c765ee2f0103be03d7de09603f630ffd06b4f7a89b1b4e910c4c435ccd6e1d64"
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
