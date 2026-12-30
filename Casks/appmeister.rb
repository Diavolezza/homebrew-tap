cask "appmeister" do
  version "0.4.1"
  sha256 "2f48411f6c5f3aa3b71283499e05e4ff4bcc8554164dfc0386648a9dc80a89ad"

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
