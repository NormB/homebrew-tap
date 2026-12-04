class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.283"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.283/sipnab-0.5.283-aarch64-apple-darwin.tar.gz"
      sha256 "e29839f039fba4ef4f691e0c1337037fc0af7b2a68fb743d0b1fbfc6e7486648"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.283/sipnab-0.5.283-x86_64-apple-darwin.tar.gz"
      sha256 "65e3108ce6e25e01a5904d07981873441b65f64b09a8b170b5353c8ecb61647e"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.283/sipnab-0.5.283-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c384e620e86872e58489f2844d0aff9a52f38b57c7061597d05873c59bdb00eb"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.283/sipnab-0.5.283-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15d12d5650867a3970082e3a05bbc04da02d490c1db13b36fa7af6f865ad661a"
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
