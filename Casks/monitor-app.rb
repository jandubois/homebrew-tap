cask "monitor-app" do
  version "0.6.3"
  sha256 "f4d12631412a14c4daa004c92e110bf2b9472a1d4794408e48df3b7fc996eaae"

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
