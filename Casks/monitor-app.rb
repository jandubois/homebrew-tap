cask "monitor-app" do
  version "0.7.1"
  sha256 "6ffa9a3eca3f613f7b7b2e44175a077b96ce5d0a9eea0dbf5aaea036d4a685d5"

  url "https://github.com/jandubois/monitor/releases/download/v#{version}/monitor-app-darwin-arm64.zip"
  name "Monitor"
  desc "Menu bar app that shows the state of your monitoring probes"
  homepage "https://github.com/jandubois/monitor"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Monitor.app"

  uninstall quit: "com.jandubois.monitor.app"

  zap trash: "~/Library/Preferences/com.jandubois.monitor.app.plist"
end
