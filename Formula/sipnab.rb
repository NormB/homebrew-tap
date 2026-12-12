class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.286"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.286/sipnab-0.5.286-aarch64-apple-darwin.tar.gz"
      sha256 "b9eb030b79cc76b66333cf760aefac7b547d844d815659ae6226ebbe40226509"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.286/sipnab-0.5.286-x86_64-apple-darwin.tar.gz"
      sha256 "75d7afc92cbb93ffe55b850f7166d89508e804815f9580a470ec3a02b9824bb9"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.286/sipnab-0.5.286-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9802a2f5f6b5716754702b789efabad7fb7f3a8d84faf114b0aa737314c40ae5"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.286/sipnab-0.5.286-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc8370241c604b448202cd874d667b3216b6d6a006aaad49210bcc207b09ddfe"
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
