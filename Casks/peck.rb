cask "peck" do
  version "0.2.1"
  sha256 "ed61635bdd25396ffdf5d4d963584e31cf003c05785761c7b035edcbf487ab0d"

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
