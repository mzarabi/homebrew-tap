cask "cmdtabby" do
  version "0.4.0"
  sha256 "ef5577f60148d66519d88ae05fa488924df4043ccb816f1db1f6b3ef3fb3dd6a"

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
