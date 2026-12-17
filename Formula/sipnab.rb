class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.298"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.298/sipnab-0.5.298-aarch64-apple-darwin.tar.gz"
    sha256 "6ef9e6e0bce92d1f330194b6d023c379465878de832c8e5733f585f3af5fef24"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.298/sipnab-0.5.298-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18f434ba02301366462a4764265b88f8ae21c2ab8f4d1a7089fd173b8af570ca"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.298/sipnab-0.5.298-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb0fef63f2131a9e58a727c1e3844f17d34f9b91b605bbaafe8d7f956e27c43a"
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
