cask "pwe-mac-monitor" do
  version "1.9.0"
  sha256 "3eef404590ae557a86999ed91e52336a7276027dd9e1e8cefab36f9ff6022551"

  url "https://github.com/kenshinice-ai/pwemacmonitor/releases/download/v#{version}/PWE-MAC-MONITOR-#{version}.dmg"
  name "PWE Monitor"
  desc "Menu-bar hardware monitor for Apple Silicon Macs"
  homepage "https://github.com/kenshinice-ai/pwemacmonitor"

  # From 1.9 the app updates itself with Sparkle once its "Update Automatically" is on. Without
  # this, `brew upgrade` and the app would each replace the other's copy and Homebrew's record of
  # the version would be wrong. With it, `brew upgrade` leaves the app alone unless --greedy.
  auto_updates true
  depends_on macos: :sonoma
  depends_on arch: :arm64

  # Renamed in 1.4.0. An upgrade from an older cask removes the old bundle, because Homebrew
  # uninstalls using the definition saved at install time — which still names the old app.
  app "PWE Monitor.app"

  # This one lives in the menu bar and is therefore almost always running when an upgrade
  # arrives. Without this, brew replaces the bundle underneath the running process: the old
  # code keeps running, the menu bar keeps showing the old version, and the upgrade looks
  # like it silently did nothing.
  uninstall quit: "au.com.pwe.macmonitor"

  zap trash: [
    "~/Library/Caches/au.com.pwe.macmonitor",
    "~/Library/HTTPStorages/au.com.pwe.macmonitor",
    "~/Library/Preferences/au.com.pwe.macmonitor.plist",
  ]
end
