cask "doodad" do
  version "0.3.0"
  sha256 "cddf4fc69cd12d2bf750ac1d9dedf01b3a1680761bb181b08905acf989eb79d9"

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
