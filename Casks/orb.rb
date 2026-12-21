cask "orb" do
  version "0.1.0"
  sha256 "35b8cec87cfdb1069207fbd7c6fb3a0978eefd3e78e628fd92858d9e0729d43f"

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
