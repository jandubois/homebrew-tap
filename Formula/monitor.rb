class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.6.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.3/monitor-darwin-arm64"
      sha256 "ccbe58cc187159be49a9b265eabdf415bed0617d92d53cf3712654a4227681c8"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.3/monitor-darwin-amd64"
      sha256 "69b79e294588410588230e023e6e2a53dd16cd42281233a2518a43f78e6b09c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.3/monitor-linux-arm64"
      sha256 "d8a6746b7a58fefb70678244130014e315277523283ada0183789c63cce0deb7"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.3/monitor-linux-amd64"
      sha256 "29674e2f39bc75390a002ab01a46cf244113d83f428d6557c34a88979d9425b7"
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
