class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.280"

  on_macos do
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.280/sipnab-0.5.280-aarch64-apple-darwin.tar.gz"
      sha256 "770eb404679668ea70e4bbb712aeba36a667210cb0315b53bd85bd0569455ac7"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.280/sipnab-0.5.280-x86_64-apple-darwin.tar.gz"
      sha256 "48a0d1a92109228013743cdeca0b58ccad548345e668339ef833e46c87d93228"
    end
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.280/sipnab-0.5.280-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b704f0f8937fe5165921118e570580dda1a1fbbd092a360285f76d06d1a403af"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.280/sipnab-0.5.280-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec356efe46d0db6a8b7b6bacc816298dd7c2cb8428304d5f3cf1f68a1afa44df"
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
