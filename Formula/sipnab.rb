class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.289"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.289/sipnab-0.5.289-aarch64-apple-darwin.tar.gz"
      sha256 "a07e9711a6d75974201446d639d838b5737782fd39b62a5f3ef00bb77a739283"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.289/sipnab-0.5.289-x86_64-apple-darwin.tar.gz"
      sha256 "da5667fe82bf38f6e2a08e2bd994cb0258e94c4aadef116eaed4819119f2a0b9"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.289/sipnab-0.5.289-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1718158627303fc29402c80d0c9667ff9fe9c6ba0699783f83e0c3fdc966f6e8"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.289/sipnab-0.5.289-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2694eb20faa2e6ade2abd92b94e67c0528cee1636a8a0baaabe6b4022bc922f1"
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
