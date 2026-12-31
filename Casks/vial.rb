cask "vial" do
  version "0.5.1"
  sha256 "fb1c35b4b69e461593d8e1ef3dd36b6f02b8d3c181f48cbe0f33c98349676b7e"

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
