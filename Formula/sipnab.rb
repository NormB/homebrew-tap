class Sipnab < Formula
  desc "SIP & RTP capture, analysis, and security tool"
  homepage "https://sipnab.com"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.5.297"

  on_macos do
    # Apple Silicon only: sipnab publishes no Intel macOS archive after
    # 0.5.293. On an Intel Mac, build it: cargo install sipnab --locked
    # (https://sipnab.com/docs/install/).
    depends_on arch: :arm64
    url "https://github.com/NormB/sipnab/releases/download/v0.5.297/sipnab-0.5.297-aarch64-apple-darwin.tar.gz"
    sha256 "d02ddf632941efe9aadb9febdc5fbf47db4896d6e4b32617a3f40f3d0d1a737f"
  end

  on_linux do
    # The gnu binaries dynamically link libpcap (and need it at runtime).
    depends_on "libpcap"
    on_arm do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.297/sipnab-0.5.297-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f8d3f45c4ee62f541fd3462fefefe188c5d841644ee4fc33aaf0e015779ab91f"
    end
    on_intel do
      url "https://github.com/NormB/sipnab/releases/download/v0.5.297/sipnab-0.5.297-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "042f72535af6ebe95976422e5a6354f56af27d9585014f38570ddba454ca71e9"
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
