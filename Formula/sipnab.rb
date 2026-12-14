class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.291"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.291/sipnab-0.5.291-aarch64-apple-darwin.tar.gz"
      sha256 "78100bddfb4a5c9408beb3e6a855aa535b44dd4abac88d69d190938b72b30551"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.291/sipnab-0.5.291-x86_64-apple-darwin.tar.gz"
      sha256 "6f74d0e3eefc3a4d78b30362081ac3b3fb49ac5fc04490cc54f049412295223e"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.291/sipnab-0.5.291-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c707e4cae0ef8810826e4599b974ff833e76f583ee9e74bf969373ec2923aa4"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.291/sipnab-0.5.291-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f2b5b6e0427c86120e3fe5184a0b4affce79242ea8f87bc8408dab022bb441fc"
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
