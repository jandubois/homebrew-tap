class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.1/monitor-darwin-arm64"
      sha256 "69ef0e5c96dc7b9c5f2311b82bf9c63690410f509ece80357f44617f44391852"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.1/monitor-darwin-amd64"
      sha256 "b6e311684840c45ce7f37a9a82920fa670fb26868f07a08c7a476d336ed9a95d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.1/monitor-linux-arm64"
      sha256 "160b77667855199621e886ceadda4a41e128535f42140a1769fe7a5d7cc0a0d5"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.1/monitor-linux-amd64"
      sha256 "378f443b526d70f25155a9f76c23646a48bf35398d9317d6522d105221b3cc75"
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
