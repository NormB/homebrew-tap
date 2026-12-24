class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.304"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.304/sipnab-0.5.304-aarch64-apple-darwin.tar.gz"
    sha256 "356d177406b5efbac6dbebd8a0c852f97c3e0a6041f9cac8babbc6c4dc8bc77e"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.304/sipnab-0.5.304-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "02b1e82e45ab7af5318f5621b81651f456f3d98a6ccc8085e63c3e192f38ab0f"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.304/sipnab-0.5.304-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b20311a0cf9df981d80f05e34b1192d78f47bd2531a6c21d526915470b95c711"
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
