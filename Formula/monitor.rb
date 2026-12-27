class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.5.1/monitor-darwin-arm64"
      sha256 "f99c0a39e2ea728c4db74b36a7330b41a781d6d2db1d371ea0729d0ee27c6d63"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.5.1/monitor-darwin-amd64"
      sha256 "0db4b82959986a0600c8280cf4b5ff432b86915124560970f5064fdec2d87c2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.5.1/monitor-linux-arm64"
      sha256 "b2d1f2196143d3962f912b8b769a6e3c0374a7bf8c7acc52edaf5d495f3bf109"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.5.1/monitor-linux-amd64"
      sha256 "4835a685d164a596e070fa5178c49857d3447af59177a423453ee267054da88c"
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
