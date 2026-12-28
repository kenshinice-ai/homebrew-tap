cask "pwe-lumen-bar" do
  version "1.2.2"
  sha256 "42cee6c5180c0bf9f5d7f2ece3fd09f1cd6d6b19d1c7a3aecf61c88bedac5983"

  url "https://github.com/kenshinice-ai/pwe-lumen-bar/releases/download/v#{version}/PWE-Lumen-Bar-#{version}.dmg"
  name "PWE Lumen Bar"
  desc "Menu-bar controls for display brightness, resolution and rotation"
  homepage "https://github.com/kenshinice-ai/pwe-lumen-bar"

  # From 1.2.2 the app updates itself with Sparkle. With this, `brew upgrade` compares the app's
  # own version and replaces only a copy older than this cask (Homebrew 6.0.0).
  auto_updates true
  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "PWE Lumen Bar.app"

  # A normal quit, never a signal: on the way out the app restores the screen colours and turns
  # displays it switched off back on.
  uninstall quit: "com.pwegroup.pwelumenbar"

  # Deliberately not listed: the forced-HiDPI files the app can write to /Library/Displays. Other
  # tools write to the same folder, and only the app knows which files are its own.
  zap trash: [
    "~/Library/Caches/com.pwegroup.pwelumenbar",
    "~/Library/HTTPStorages/com.pwegroup.pwelumenbar",
    "~/Library/Logs/PWE Lumen Bar",
    "~/Library/Preferences/com.pwegroup.pwelumenbar.plist",
    "~/Library/Preferences/com.pwegroup.pwelumenbar.settings.plist",
  ]

  caveats <<~EOS
    Before you uninstall, in PWE Lumen Bar:
      - turn every display back on
      - if you forced HiDPI on a display, choose "Remove the HiDPI override…" for it
  EOS
end
