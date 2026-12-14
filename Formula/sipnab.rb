class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.290"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.290/sipnab-0.5.290-aarch64-apple-darwin.tar.gz"
      sha256 "dfb627fe8effe975a0e3c2dd2cd58e1c1fe7197627bbcc33d2fd7b46205405d8"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.290/sipnab-0.5.290-x86_64-apple-darwin.tar.gz"
      sha256 "9a489ad6fc08b4fa01a6b763e081f8066b94964b939b90b89172bbc79de4ac1d"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.290/sipnab-0.5.290-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c6d71f8ad284c04d2aac0091f07b101450f32526547bc811acf61841b5f185af"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.290/sipnab-0.5.290-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4a94655714934730c1abaf341d343a82b9d6ca65ea1496b4aefbc34a40e75c6"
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
