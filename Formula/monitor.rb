class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.7.0/monitor-darwin-arm64"
      sha256 "29781f4174a19d6cc1863846bde6d3acd8518b7e0d510c6ba03f6a0d5a2c5b04"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.7.0/monitor-darwin-amd64"
      sha256 "210d4780dcbc459a609e9f5f966b1e31663da3ba68fca2fe336b8e4ca1885a9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.7.0/monitor-linux-arm64"
      sha256 "34c6de0a038483d8a17cba2155ce944cdfad62985ad7e21d3316e10b9f2c3ba1"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.7.0/monitor-linux-amd64"
      sha256 "48b745722a928a734908e4b318d2df318ae3e27bb2203895e9bea1907be09aa3"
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
