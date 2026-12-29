class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.7.1/monitor-darwin-arm64"
      sha256 "059dbe45d207440a78320b922a3c2c4f814ad047552fbda3baca3a3d94564ece"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.7.1/monitor-darwin-amd64"
      sha256 "188c6babf8bbb6d8d09093eed82da93798a16398dad936d80c20b78f0cbfe401"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.7.1/monitor-linux-arm64"
      sha256 "651fac1d9bd7e5b26f6dfad21feb6067fde07e886c2b991eb8df3b7c389a29ca"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.7.1/monitor-linux-amd64"
      sha256 "b1e1bf81023915a19072fc4de96d64fade976f43ac4ed9a6c96a3534df2b04c5"
    end
  end

  def install
    binary = Dir.glob("monitor*").first
    bin.install binary => "monitor"
  end

  test do
    system bin/"monitor", "--help"
  end
end
