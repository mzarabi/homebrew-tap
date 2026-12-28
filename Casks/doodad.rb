cask "doodad" do
  version "0.9.0"
  sha256 "5cee404a43bb1a63c8dbd2494963f1113ba9f7ad2f82c39a0a741ec7bb7b88cd"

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
