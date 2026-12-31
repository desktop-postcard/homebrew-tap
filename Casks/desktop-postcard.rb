cask "desktop-postcard" do
  version "2.2.2"
  sha256 "f237280d2360c354160313278c6a63e2c916836bb5f26fe2d552bcad493755c5"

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
