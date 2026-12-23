class Umbra < Formula
  desc "Local workflow predictions and project memory for coding agents"
  homepage "https://github.com/Alphabetsoup16/umbra"
  url "https://github.com/Alphabetsoup16/umbra/releases/download/v3.9.0/umbra-3.9.0-source.zip"
  version "3.9.0"
  sha256 "ff00771bf17f6c09f37e237954d1850e7733d16bbc0786df4908fc517da1ed11"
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
    <<~EOS
      Run umbra demo to try a prediction without connecting an agent.
      Preview optional account-wide hooks with #{opt_bin}/umbra setup.
      Upgrades preserve your Predict setting. See umbra predict --help for controls.
    EOS
  end

  test do
    assert_equal "umbra #{version}", shell_output("#{bin}/umbra --version").strip
    assert_match "MATCH", shell_output("#{bin}/umbra demo")
    assert_match "MISS", shell_output("#{bin}/umbra demo --edit")
    assert_match "--auto", shell_output("#{bin}/umbra predict --help")
  end
end
