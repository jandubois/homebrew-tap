cask "monitor-app" do
  version "0.6.2"
  sha256 "4bd5304335123104ab561beb1a5ed6e74ac7553820314f8cb00703a13e5196c7"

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
