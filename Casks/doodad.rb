cask "doodad" do
  version "0.6.0"
  sha256 "7b0286c75cef3ed38d9f6f383909aeae89d77e71ab419bc670a7c56069675e71"

  url "https://github.com/mzarabi/Doodad/releases/download/v#{version}/Doodad-#{version}.zip"
  name "Doodad"
  desc "Menu bar tools: hyper key, clipboard history, window and cleaning modes"
  homepage "https://github.com/mzarabi/Doodad"

  depends_on macos: :tahoe

  app "Doodad.app"

  # The app is signed but not notarized, so clear the quarantine flag to let it open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Doodad.app"]
  end

  uninstall quit: "dev.zarabi.Doodad"

  zap trash: [
    "~/Library/Application Support/Doodad",
    "~/Library/Preferences/dev.zarabi.Doodad.plist",
  ]
end
