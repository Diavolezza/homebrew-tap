cask "osxappupdater" do
  version "0.2.0"
  sha256 "da70b73e9576960364f37b01c84044a184e6ce9feeec60be9c5d8c7360dbcc12"

  url "https://github.com/Diavolezza/OSXAppUpdater/releases/download/v#{version}/OSXAppUpdater-#{version}.zip"
  name "OSXAppUpdater"
  desc "Shows available updates for all installed apps and Homebrew packages"
  homepage "https://github.com/Diavolezza/OSXAppUpdater"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "OSXAppUpdater.app"

  uninstall quit: "de.wanner-it.osxappupdater"

  zap trash: [
    "~/Library/Application Support/OSXAppUpdater",
    "~/Library/Preferences/de.wanner-it.osxappupdater.plist",
  ]
end
