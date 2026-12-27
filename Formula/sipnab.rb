class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.2"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.2/sipnab-0.6.2-aarch64-apple-darwin.tar.gz"
    sha256 "85cfcfbf4f37ea84c352c46c324c383009693d43f73c6027e43f0a58e2c5e578"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.2/sipnab-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c478822dd036d7a740a88609cf0329b6cdfad9f5d4aac34d058bc5bfc0f9fcc"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.2/sipnab-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "612159c188eeab95f5139cd200a1791d7e13f1f0a36692af3c75c3d9c4d09c2e"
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
