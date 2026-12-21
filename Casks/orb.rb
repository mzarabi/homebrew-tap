cask "orb" do
  version "0.2.0"
  sha256 "4bf68813f9eed908e24ec5e968c9494d759805a214df0c70353e767aa35aa5ab"

  url "https://github.com/mzarabi/Orb/releases/download/v#{version}/Orb-#{version}.zip"
  name "Orb"
  desc "Menu bar system monitor"
  homepage "https://github.com/mzarabi/Orb"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Orb.app"

  # The app is signed but not notarized, so clear the quarantine flag to let it open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Orb.app"]
  end

  uninstall quit: "dev.zarabi.Orb"

  zap trash: "~/Library/Preferences/dev.zarabi.Orb.plist"
end
