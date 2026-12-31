class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.7"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.7/sipnab-0.6.7-aarch64-apple-darwin.tar.gz"
    sha256 "02cc4c437d56cc2ed2996daafe1fb507ed671f0b1f71d4eb3ae8eca6a0afa766"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.7/sipnab-0.6.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "20bb26968c0b15aa65201006441e994361b48d3c83d5de2994af9a4f759d6b1a"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.7/sipnab-0.6.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dded82ea7303dbbffb68ef02304e8be1415ae3c77284b5da3a6186d3e65ff23f"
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
