class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.278"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.278/sipnab-0.5.278-aarch64-apple-darwin.tar.gz"
      sha256 "d0cba2fac5174ad08389b5d1c421662ca978cf04fe0b9d18b6548e76ad4f6f28"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.278/sipnab-0.5.278-x86_64-apple-darwin.tar.gz"
      sha256 "6ccb9cc65f92ab101164791edb4305a73d856cb5b09eca19bc4b141b8c16c044"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.278/sipnab-0.5.278-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "292a906f3dbb6b82284ec973f9f69f1b0ed70f5040fae2c9a7358d7b73938bc8"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.278/sipnab-0.5.278-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1cc633ae55666865424ca595b7dd1b54315f3cc583de93d903716fa590791360"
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
