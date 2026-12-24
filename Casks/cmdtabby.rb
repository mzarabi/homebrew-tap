cask "cmdtabby" do
  version "0.2.1"
  sha256 "1492cdf59cf53a0542ce9d63adc3b5184c5b196058ecc4b65adaba2830e40d26"

  url "https://github.com/mzarabi/CmdTabby/releases/download/v#{version}/CmdTabby-#{version}.zip"
  name "CmdTabby"
  desc "Window switcher that replaces Command-Tab"
  homepage "https://github.com/mzarabi/CmdTabby"

  depends_on macos: :tahoe

  app "CmdTabby.app"

  # The app is signed but not notarized, so clear the quarantine flag to let it open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/CmdTabby.app"]
  end

  uninstall quit: "dev.zarabi.CmdTabby"

  zap trash: "~/Library/Preferences/dev.zarabi.CmdTabby.plist"

  caveats <<~EOS
    CmdTabby needs Accessibility. It asks on first launch.
  EOS
end
