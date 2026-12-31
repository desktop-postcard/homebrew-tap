cask "desktop-postcard" do
  version "2.2.3"
  sha256 "be45c89090b04d9448e4e5cc5e0e6bc32bcdb93481307fcfbb9f8cfe4b251f37"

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
