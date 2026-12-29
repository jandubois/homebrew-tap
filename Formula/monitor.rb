class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.9.0/monitor-darwin-arm64"
      sha256 "3fe2dbd8ac154e400a5c131887e1bf50c4296623d1e51d4c79be6bdc60316237"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.9.0/monitor-darwin-amd64"
      sha256 "6e31fbfc1419f77dbcc2a0f52a2b90f34641a6177fb886bd0b9da0c6b579672f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.9.0/monitor-linux-arm64"
      sha256 "45dd135b9d92ee2da2792e6cbcd5ed3aec24ace5bac48abfe513a32b438e736e"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.9.0/monitor-linux-amd64"
      sha256 "31eeffd0727acdede45ec505b20b2c4abb25e4ffc32d7f65792d975da8392df7"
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
