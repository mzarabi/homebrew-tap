cask "vial" do
  version "0.4.0"
  sha256 "ce4a49734b16e06ebb2738cd0aa418d87e3fb05dd40a2cf39ca19501bbb27139"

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
