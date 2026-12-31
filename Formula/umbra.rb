class Umbra < Formula
  desc "Local workflow predictions and project memory for coding agents"
  homepage "https://github.com/Alphabetsoup16/umbra"
  url "https://github.com/Alphabetsoup16/umbra/releases/download/v6.2.0/umbra-6.2.0-source.zip"
  version "6.2.0"
  sha256 "7ca4fd139747d100d1fa1510c7a57a73490ab46d003046572265d6289077c0e2"
  license "Apache-2.0"

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args, "--bin", "umbra-native"
    mv bin/"umbra-native", bin/"umbra"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.md", "SECURITY.md"
    (doc/"docs").install "docs/privacy.md"
  end

  def caveats
    <<~EOS
      Run umbra demo to try a prediction without connecting an agent.
      Review optional account-wide hooks with #{opt_bin}/umbra setup.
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
