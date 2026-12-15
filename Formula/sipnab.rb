class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.293"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.293/sipnab-0.5.293-aarch64-apple-darwin.tar.gz"
      sha256 "d70f2d67a19c89dbb7bc740ac9d8f2da5b6e0ca36fd7f55f785a8c2cbc03d4d6"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.293/sipnab-0.5.293-x86_64-apple-darwin.tar.gz"
      sha256 "b415c64e8da3db62e6e11c0cf71e4f3d6239bf1c11c31b2dc4c83f5cba277a1b"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.293/sipnab-0.5.293-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b84784afdba2b35d6b6432709be0eabaeceb4f10509460dbf39ff41d374f3f3"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.293/sipnab-0.5.293-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ccea82a572b67d2fee469f22ac040d41ab45f13aff13ac13ab3645262d10a23"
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
