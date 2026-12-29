class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.4"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.4/sipnab-0.6.4-aarch64-apple-darwin.tar.gz"
    sha256 "196d72a98549b84a327a8e8dcafde33a4adda54b576bbb2595258b58e91683bd"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.4/sipnab-0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ac835ecbcf07d88d4a5389e5cb434f254851f098c90934e229933ccf7871bbc"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.4/sipnab-0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "13ed958859929c35e39f79b480c2994651616ac6a873ab20045b38561ff9006e"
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
