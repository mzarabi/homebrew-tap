cask "doodad" do
  version "0.4.0"
  sha256 "123a7c328ca7480cdfe7fad2dbefb5008325307a99beededde1c22ace8070948"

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
