class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.285"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.285/sipnab-0.5.285-aarch64-apple-darwin.tar.gz"
      sha256 "799c4d908102bb1140db5caa08677528bb595f8ec4f674e256fad6f79adb702a"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.285/sipnab-0.5.285-x86_64-apple-darwin.tar.gz"
      sha256 "607f7a1c424a7433bf6e8f097f1dc2ccccfffd8a9fa2c0c056276228bf42ff53"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.285/sipnab-0.5.285-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "77406ce367c9c1aab6e27763bb8b2e94bf14c8d645ae7010e296b6e2d17b78a5"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.285/sipnab-0.5.285-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6835c3e3fa428c80d7728b1a9b6d4fcead67a1dd701c172ffd153feaf9f8dad4"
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
