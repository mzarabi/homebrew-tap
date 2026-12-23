cask "leadkey" do
  version "0.2.0"
  sha256 "075ea757e5cc6cffe3f5bb3328f6644eecbdce7d18f92a757e9b6b6316e1740c"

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
