cask "nycto" do
  version "2.0.0"
  sha256 :no_check

  url "https://assets.core-byte.com/apps/nycto-latest.zip"
  name "Nycto"
  desc "Native macOS GUI for launchd services, live logs, visual plist editing, and remote Mac management"
  homepage "https://nycto.core-byte.com/"

  depends_on macos: ">= :sonoma"

  app "Nycto.app"

  zap trash: [
    "~/Library/Application Support/com.launcher.app",
    "~/Library/Caches/com.launcher.app",
    "~/Library/Preferences/com.launcher.app.plist",
    "~/Library/Saved Application State/com.launcher.app.savedState",
  ]
end
