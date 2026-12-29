cask "monitor-app" do
  version "0.7.0"
  sha256 "547d32c2c67df9c42bf7355208a172063eda13fd81d746f84f0660cee43edc31"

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
