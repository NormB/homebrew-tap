class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.282"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.282/sipnab-0.5.282-aarch64-apple-darwin.tar.gz"
      sha256 "2fb592e29b5878af7670f1a3cd593fb6da87d0a318fbcc1fb2c21f58491c75c3"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.282/sipnab-0.5.282-x86_64-apple-darwin.tar.gz"
      sha256 "f0a8fa1150566c8c1a8837e51faea7d1c9b67fa0ff654eda71851edb47aedc8e"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.282/sipnab-0.5.282-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b20d0fec70327b7a1d3029baeb3ca3c53bdbadbb9227c93e836f970d310b6ed"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.282/sipnab-0.5.282-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a542b42bf25764e90b9bf9683d5b92850d5753a36b397acf8d5fea001d95e9f"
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
