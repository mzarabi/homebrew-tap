cask "cmdtabby" do
  version "0.5.0"
  sha256 "9eb579b5fff485f83d82debe5fb2de0f6599e787cae2df289a78b1568e9d783e"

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
