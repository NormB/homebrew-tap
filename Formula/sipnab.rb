class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.299"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.299/sipnab-0.5.299-aarch64-apple-darwin.tar.gz"
    sha256 "4578a4dc3662f7c8dbfdc24ff211c0674b1b88d71b4181159d06470a422d71d5"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.299/sipnab-0.5.299-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae1e043840f7d0e7f80c3c859be1f4ad44fce19cc515cae23ab834188e85cfef"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.299/sipnab-0.5.299-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6d0bb4b1eac927d1785014cdcf896c1aa75dacda0e7c9f071f9b5a273bf51ae3"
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
