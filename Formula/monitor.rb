class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.4.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.4.5/monitor-darwin-arm64"
      sha256 "e3ad7788ef8db6257a3985eca057e3baca3b93fbaaba40d6a2544868d7941b46"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.4.5/monitor-darwin-amd64"
      sha256 "199357e8176d415d50374d4d2f5db721e99995c65725ecefd23c8bda06ea955d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.4.5/monitor-linux-arm64"
      sha256 "0fa5c387968479625f13fd8eadb361ef2e1a8b45fca095f00480f63d8d27c134"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.4.5/monitor-linux-amd64"
      sha256 "f81448f450340141c637d694773905879ffdfb1b191b6bff88665b73852d34bc"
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
