class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.292"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.292/sipnab-0.5.292-aarch64-apple-darwin.tar.gz"
      sha256 "44c4c44aa262d5325243b291dcf6288ce34243740d77361523c19cb84d0bf32e"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.292/sipnab-0.5.292-x86_64-apple-darwin.tar.gz"
      sha256 "89037d88dea3c1a90500fb0f7c1a4f6b0e018dbcfa3d82a2b75f6279047bff77"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.292/sipnab-0.5.292-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "afc2d726d3e52c192e9ccc8062db169c45fe718f57196f5d3c8ce96f00c0ce78"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.292/sipnab-0.5.292-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5503a3dcdfa2bf2cd7e2e8827b18b785a1c5c1439ca84130c3424b1417b61fc"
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
