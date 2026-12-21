class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.300"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.300/sipnab-0.5.300-aarch64-apple-darwin.tar.gz"
    sha256 "4ef497e6f27f72a795446dd4a997e34ed5a3d703ea8f7993fc1960143ff58ee0"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.300/sipnab-0.5.300-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7803380fbd4b834405b351edb576b71a57c33d7c8ebf0ca5348a7eb9a5e59760"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.300/sipnab-0.5.300-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e126ae010481aefbbbd69d76c8a29ca8518ba49023af7602b2805ce9b28e5404"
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
