class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.2/monitor-darwin-arm64"
      sha256 "f4666ea870c8f309876ea49ec17d86e32717cb325d723e0cbf74ad1fc3f89120"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.2/monitor-darwin-amd64"
      sha256 "715d39bfb111d8a004fd476d223f1bd9ec6b28549cc57bc321c0bd0ce4a3150e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.2/monitor-linux-arm64"
      sha256 "d042bdfeff29211c77d583e76c58c44b92e1631818a95ba4b2b1c78f462fcc9a"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.6.2/monitor-linux-amd64"
      sha256 "9e1e9d13c1c958db38207101de9e721c013abb7fbb73c4a096d8b28ad7fb58d7"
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
