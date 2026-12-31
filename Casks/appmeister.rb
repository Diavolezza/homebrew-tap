cask "appmeister" do
  version "0.6.0"
  sha256 "93ce1ca268d4ab13d4471d7d57b32002fef918cab6dbeed26edc2d153404d68b"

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
