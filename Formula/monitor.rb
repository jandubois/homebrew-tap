class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.0/monitor-darwin-arm64"
      sha256 "b22d7b6319bad8190940b3c51fc2f1f4bb6dc842aabe41c98595a7c30a376550"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.0/monitor-darwin-amd64"
      sha256 "1935e4eb4c9d168bf5520bb65a175c881d021b709ce89fa020e24effceb96560"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.0/monitor-linux-arm64"
      sha256 "3e7dd249d3f8ab25e8fd62e77f2d3b463bd540c148c1e9ffdd36cc552daee0e7"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.0/monitor-linux-amd64"
      sha256 "be557b77c1f759ebed563ce17a8b4c3b853db8003c7c6e33712b59e79e2e3e0b"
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
