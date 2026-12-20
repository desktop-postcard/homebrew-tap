cask "desktop-postcard" do
  version "2.1.0"
  sha256 "766507c2dc7ef08085bd716148bbefee2b8fbf7fd510dc242bcab4424722fad4"

  url "https://github.com/desktop-postcard/desktop-postcard/releases/download/v#{version}/DesktopPostcard-#{version}.dmg",
      verified: "github.com/desktop-postcard/desktop-postcard/"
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
