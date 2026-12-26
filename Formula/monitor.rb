class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.5.0/monitor-darwin-arm64"
      sha256 "26d0b44d832abd074357afe6bac8524e67b87607b48f7e904786f886622e3edb"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.5.0/monitor-darwin-amd64"
      sha256 "aefd6a614aa0fadac2ebea4674f692459349153d91b4fae68da4e3cc5db981fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.5.0/monitor-linux-arm64"
      sha256 "7e439ffcc92cb4935985a9afc691f1f18e14b892a882d4c93a12cbfa37dbdbd8"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.5.0/monitor-linux-amd64"
      sha256 "7370404aafb05b5fd1ce3055584ba47840b79e220fe390e835e79333a7a44291"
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
