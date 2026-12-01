class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.279"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.279/sipnab-0.5.279-aarch64-apple-darwin.tar.gz"
      sha256 "feab5ef8c151aa59a8b464d6cafb976abdf2c92fa68b75651e2249c0b5766ac7"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.279/sipnab-0.5.279-x86_64-apple-darwin.tar.gz"
      sha256 "1b5725f16bd83b09b8eb2ae5c7ab1caa23e27e11065ef3bd649b8823b30d28e3"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.279/sipnab-0.5.279-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f6ddc367114e7e76bd850745edc8fb226422b642ef713ba8021493dcdbb3fbb"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.279/sipnab-0.5.279-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0d0b62b41de744033327f788ebef0c3d91cf8be4812cfb932e1ac5477d15edc3"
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
