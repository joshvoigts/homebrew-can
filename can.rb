class Can < Formula
  version "0.9.0"
  desc "Cross-platform command line tool for moving files to the trash"
  homepage "https://github.com/joshvoigts/can"
  license "MIT"
  depends_on macos: ">= :sequoia"

  on_macos do
    on_arm do
      url "https://github.com/joshvoigts/can/releases/download/v#{version}/can-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "56f5bd3137dafb68788ba2f5c121edcd26ba2702504aa8d208d295eaf5325cca"
    end
    on_intel do
      url "https://github.com/joshvoigts/can/releases/download/v#{version}/can-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "71d60780a4640ff458c66e6c2d00905968bfb3731d7e9f9801f8454999a96f6a"
    end
  end

  def install
    bin.install "can"
  end
end
