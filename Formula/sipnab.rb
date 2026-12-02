class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.281"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.281/sipnab-0.5.281-aarch64-apple-darwin.tar.gz"
      sha256 "1c6d4ea33aea10cf18b40559e875c5a8b7a329e1e610d16d744a1482bf50230e"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.281/sipnab-0.5.281-x86_64-apple-darwin.tar.gz"
      sha256 "36cb6e3900cfc11d5c55e087503c3643a6fa9b6bbdb4a0a6ba3244c096b09145"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.281/sipnab-0.5.281-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d62c3184699c88fa068b1aa8d235abfd4362ed405a625ecdf9e807979a2c82d3"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.281/sipnab-0.5.281-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04239c1d86b52f42c5a06f055731a44b91d937787ccac98da00343c7c227b8f8"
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
