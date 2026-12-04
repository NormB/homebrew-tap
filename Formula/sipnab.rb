class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.284"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.284/sipnab-0.5.284-aarch64-apple-darwin.tar.gz"
      sha256 "8dcb3906a700abd36c8119d40c55bd64a5bb8b19ce6951be0fad338d482b4794"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.284/sipnab-0.5.284-x86_64-apple-darwin.tar.gz"
      sha256 "922208cd61855ad9b73148f68fb92565c759fc2d54bcec0a734f9962172393b6"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.284/sipnab-0.5.284-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4861ef7ecd90fbf64513d4f727b7382a330397d307b3611c352916624f8fbc29"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.284/sipnab-0.5.284-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83df8568e9ff8a9fe8ab47677a7c435b0dad074f0d7bbc90248921f45dbe9fea"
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
