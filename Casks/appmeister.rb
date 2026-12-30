cask "appmeister" do
  version "0.5.0"
  sha256 "a15637133b7ca06d57801a1451af654cfcd32cefda7d9dcc30dfcdce5b5e1a0b"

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
