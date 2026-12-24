class Umbra < Formula
  desc "Local workflow predictions and project memory for coding agents"
  homepage "https://github.com/Alphabetsoup16/umbra"
  url "https://github.com/Alphabetsoup16/umbra/releases/download/v6.0.1/umbra-6.0.1-source.zip"
  version "6.0.1"
  sha256 "3be349035310fe9357291099ac41970c38b020b0e813de60ffa85296a2239f89"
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
