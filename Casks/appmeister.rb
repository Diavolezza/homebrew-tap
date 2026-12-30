cask "appmeister" do
  version "0.4.2"
  sha256 "d0d4aa71f153506ea818a0c96ccf3346ae7ed6a022e0c7e7d7c7fd486125b01d"

  url "https://github.com/Diavolezza/Appmeister/releases/download/v#{version}/Appmeister-#{version}.zip"
  name "Appmeister"
  desc "Shows available updates for all installed apps and Homebrew packages"
  homepage "https://github.com/Diavolezza/Appmeister"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Appmeister.app"

  uninstall quit: "de.wanner-it.osxappupdater"

  zap trash: [
    "~/Library/Application Support/Appmeister",
    "~/Library/Caches/Appmeister",
    "~/Library/Preferences/de.wanner-it.osxappupdater.plist",
  ]
end
