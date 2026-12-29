cask "peck" do
  version "0.3.0"
  sha256 "c1838fa9c53ca8ac9734682f2f8f71c891d2885757c058632ccfbd4ea35a1619"

  url "https://github.com/mzarabi/Peck/releases/download/v#{version}/Peck-#{version}.zip"
  name "Peck"
  desc "Todo list in the menu bar"
  homepage "https://github.com/mzarabi/Peck"

  depends_on macos: :tahoe

  app "Peck.app"

  # The app is signed but not notarized, so clear the quarantine flag to let it open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Peck.app"]
  end

  uninstall quit: "dev.zarabi.Peck"

  zap trash: [
    "~/Library/Application Support/Peck",
    "~/Library/Preferences/dev.zarabi.Peck.plist",
  ]
end
