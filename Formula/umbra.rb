class Umbra < Formula
  desc "Local shadow predictions and project memory for coding agents"
  homepage "https://github.com/Alphabetsoup16/umbra"
  url "https://github.com/Alphabetsoup16/umbra/releases/download/v0.14.0/umbra-0.14.0-source.zip"
  version "0.14.0"
  sha256 "6d8880f81198f156ef9f3c3fa2dad06ab5bb47c73b533509b7bd4c12ffa96013"
  license "Apache-2.0"

  depends_on "rust" => :build
  depends_on :macos
  depends_on arch: :arm64

  def install
    system "cargo", "build", "--release", "--locked", "--bin", "umbra-native"
    bin.install "target/release/umbra-native" => "umbra"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.md", "SECURITY.md"
    (doc/"docs").install "docs/privacy.md"
  end

  def caveats
    "Run #{opt_bin}/umbra setup to preview optional account-wide hooks before connecting clients."
  end

  test do
    assert_equal "umbra #{version}", shell_output("#{bin}/umbra --version").strip
  end
end
