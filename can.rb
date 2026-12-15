class Can < Formula
  version "0.10.0"
  desc "Cross-platform command line tool for moving files to the trash"
  homepage "https://github.com/joshvoigts/can"
  license "MIT"
  depends_on macos: ">= :sequoia"

  on_arm do
    url "https://github.com/joshvoigts/can/releases/download/v#{version}/can-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "47f197bc5745620822437e443e1b1861f35b608de91c2b1e708e9955c6b47eda"
  end

  on_intel do
    url "https://github.com/joshvoigts/can/releases/download/v#{version}/can-#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "3f1a265e82745bc6d2e5152550e215f686e8e665285fe0a74f80fce7edaf5e3e"
  end

  def install
    bin.install "can"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/can --version")
  end
end
