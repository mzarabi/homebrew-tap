cask "doodad" do
  version "0.2.0"
  sha256 "45ace35b67ae5c65ac80ff2a853d3a01e7c055fad2ad1d3a48dec2134c0ecf35"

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

  caveats <<~EOS
    The hyper key, window management and cleaning mode need Accessibility.
  EOS
end
