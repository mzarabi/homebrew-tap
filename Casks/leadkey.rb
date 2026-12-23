cask "leadkey" do
  version "0.2.2"
  sha256 "abeae9fbb735a751e795579af4e60010eb81a6be87889176869cdc43fc1c0ed9"

  url "https://github.com/mzarabi/LeadKey/releases/download/v#{version}/LeadKey-#{version}.zip"
  name "LeadKey"
  desc "Leader key launcher for apps, sites, folders and scripts"
  homepage "https://github.com/mzarabi/LeadKey"

  depends_on macos: :tahoe

  app "LeadKey.app"

  # The app is signed but not notarized, so clear the quarantine flag to let it open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/LeadKey.app"]
  end

  uninstall quit: "dev.zarabi.LeadKey"

  zap trash: [
    "~/.config/leadkey",
    "~/Library/Preferences/dev.zarabi.LeadKey.plist",
  ]

  caveats <<~EOS
    LeadKey asks for Input Monitoring (Tap) or Accessibility (Hold).
  EOS
end
