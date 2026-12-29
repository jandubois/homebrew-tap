class Monitor < Formula
  desc "Personal infrastructure monitoring with self-describing probes"
  homepage "https://github.com/jandubois/monitor"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.8.0/monitor-darwin-arm64"
      sha256 "a8f17498a8b117b05877330fa19bcb5c747883729da1af9371b7c07998ac0c3a"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.8.0/monitor-darwin-amd64"
      sha256 "785af5dde17a1de0e3e9d90b6ed5a501d5070ba9ca97cb11cc440efe7a1c2266"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jandubois/monitor/releases/download/v0.8.0/monitor-linux-arm64"
      sha256 "45dd9e566a54b3bec677c393a16e5992850d292cbacdf8b9f4488f895f76451c"
    end
    on_intel do
      url "https://github.com/jandubois/monitor/releases/download/v0.8.0/monitor-linux-amd64"
      sha256 "21c936d962e98ffd5b65b69b5fa03fc0eab25bb8338f9585819d77bdd570fb5b"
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
