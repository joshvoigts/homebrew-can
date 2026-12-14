class Can < Formula
  version "0.9.0"
  desc "Cross-platform command line tool for moving files to the trash"
  homepage "https://github.com/joshvoigts/can"

  url "https://github.com/joshvoigts/can/releases/download/v#{version}/can-#{version}-x86_64-apple-darwin.tar.gz"
  sha256 "71d60780a4640ff458c66e6c2d00905968bfb3731d7e9f9801f8454999a96f6a"

  def install
    bin.install "can"
  end
end
