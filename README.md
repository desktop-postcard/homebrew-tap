# Desktop Postcard for Homebrew

Install [Desktop Postcard](https://desktoppostcard.com), a menu bar app that sets your wallpaper to the daily Windows Spotlight or Bing image, on a Mac with Apple Silicon and macOS 15 or later:

```sh
brew install --cask desktop-postcard/tap/desktop-postcard
```

Desktop Postcard is signed and notarized by Apple: the first time you open it, macOS asks whether to open an app downloaded from the Internet. Click **Open**.

Desktop Postcard updates itself. Uninstall with `brew uninstall --cask desktop-postcard` (add `--zap` to also remove its settings).

This tap is updated automatically when Desktop Postcard is released. Issues and ideas: [desktop-postcard/desktop-postcard](https://github.com/desktop-postcard/desktop-postcard/issues).
