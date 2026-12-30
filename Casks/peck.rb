cask "peck" do
  version "0.4.0"
  sha256 "3610a7ff7b6553e771cf234bd4a8005b18c70c0e64a0e64901e8c41e17d084fa"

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
