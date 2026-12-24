cask "desktop-postcard" do
  version "2.2.0"
  sha256 "1a3afc8a603ef499ad6ee04d71fc22e0ce92e324c7693180a4eb9b3d2a1ccfc8"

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
