cask "peck" do
  version "0.2.0"
  sha256 "d5e0e9fc53a5eab3e55937585bcdd4d78adf5866edc0c08d6c946fd850600481"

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
