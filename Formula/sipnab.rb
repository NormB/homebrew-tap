class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.287"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.287/sipnab-0.5.287-aarch64-apple-darwin.tar.gz"
      sha256 "b12cf6f4c368dcce8c105b7c126569331bc129da6ded4e08759d3693cc8705e8"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.287/sipnab-0.5.287-x86_64-apple-darwin.tar.gz"
      sha256 "815bbbf4c313e45a2dbbabff54e5f62ef1874ac3b76ee3f51ba2c5f14fd2a893"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.287/sipnab-0.5.287-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5266c89626c5f2000da138d48cd5af09c5a58f725800391c7b1ac959bb4c5fe"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.287/sipnab-0.5.287-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91aeb89830b90d53ff892a16fa319647e17498abf6489eb357bc1c9ba1efe3b2"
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
