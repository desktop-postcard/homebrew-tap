cask "desktop-postcard" do
  version "2.2.1"
  sha256 "91fdbee3cd3185db8c86e928839023ff7a72dc52096d5aa71a492f4137c2d4a3"

  url "https://github.com/desktop-postcard/desktop-postcard/releases/download/v#{version}/DesktopPostcard-#{version}.dmg"
  name "Desktop Postcard"
  desc "Sets the daily Windows Spotlight or Bing image as the wallpaper"
  homepage "https://desktoppostcard.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Desktop Postcard.app"

  uninstall quit: "app.desktoppostcard"

  zap trash: [
    "~/Library/Application Scripts/app.desktoppostcard",
    "~/Library/Containers/app.desktoppostcard",
  ]
end
