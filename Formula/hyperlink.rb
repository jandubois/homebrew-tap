class Hyperlink < Formula
  desc "Extract hyperlinks from browser tabs as markdown"
  homepage "https://github.com/jandubois/hyperlink"
  url "https://github.com/jandubois/hyperlink/releases/download/v0.4.0/hyperlink-macos-arm64.zip"
  version "0.4.0"
  sha256 "f6dfea775896122a64c5d04e55f28765813e6fb661facf534010c2ed9b02bee5"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hyperlink"
  end

  test do
    system bin/"hyperlink", "--version"
  end
end
