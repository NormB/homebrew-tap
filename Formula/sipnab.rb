class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.288"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.288/sipnab-0.5.288-aarch64-apple-darwin.tar.gz"
      sha256 "b08fb1e5c53a1e7804961d6e282b196ec8133161cf39b71faba6200efe0071a5"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.288/sipnab-0.5.288-x86_64-apple-darwin.tar.gz"
      sha256 "c0a4438cadf4a72a6030044ac811730639923b303cc9fe4d2f7e3f1b57858eed"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.288/sipnab-0.5.288-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5a1d01077a6178ec839361f2f71e8e310673717806afc0b92f18f31eae41c84"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.288/sipnab-0.5.288-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cbabf415edee356c027de7158dddabb30ad117a5bcaea3c8d7203092924eba25"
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
