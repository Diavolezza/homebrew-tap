cask "appmeister" do
  version "0.3.1"
  sha256 "f0a8132466f1597c1755b0a6c8b278ff6af03e2f6db28b9a03c27f7d24d80ad8"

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
