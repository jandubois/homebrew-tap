cask "monitor-app" do
  version "0.9.0"
  sha256 "4c199319500b9e1331d0756a5b64167c219c38a4f7d331aa1c2c8a428fbecd51"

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
