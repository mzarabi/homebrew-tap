cask "vial" do
  version "0.5.0"
  sha256 "9bf48dace264fa66fa5869ea1ebf5f0dbbfc8b3fabeec6dc2fa58d4bb7e40752"

  url "https://github.com/mzarabi/Vial/releases/download/v#{version}/Vial-#{version}.zip"
  name "Vial"
  desc "Menu bar system monitor"
  homepage "https://github.com/mzarabi/Vial"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Vial.app"

  # The app is signed but not notarized, so clear the quarantine flag to let it open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vial.app"]
  end

  uninstall quit: ["dev.zarabi.Vial", "dev.zarabi.Orb"]

  zap trash: "~/Library/Preferences/dev.zarabi.Vial.plist"
end
