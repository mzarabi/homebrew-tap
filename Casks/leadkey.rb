cask "leadkey" do
  version "0.3.0"
  sha256 "0f84e3afd1eed087cfde9a76d1c419fd3892d769e991fb1f2103970242e52e0b"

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
