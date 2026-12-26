class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.6.1"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.6.1/sipnab-0.6.1-aarch64-apple-darwin.tar.gz"
    sha256 "51e862e438ffe4163a829ca95d4f40d48081186e205cc941fba5c5772d45595b"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.1/sipnab-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73d60523fb783cf65582b0d5d995598c7ad7678559e5746a4714407528f4d6b5"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.6.1/sipnab-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5dc92969273d615c7b28a571561dc7984988cc41527693b8f04aa34a4fe49971"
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
