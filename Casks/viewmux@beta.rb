cask "viewmux@beta" do
  version "0.1.0-beta.2"
  sha256 "82339b9656dcd79679cca4a6521cd24eadfad5188da64b176a46e567533bc2ba"

  url "https://github.com/AnisAbdellatif/Viewmux/releases/download/v#{version}/viewmux-#{version}-macos-universal.dmg"
  name "Viewmux (Beta)"
  desc "Beta of the desktop player for YouTube and Kick"
  homepage "https://github.com/AnisAbdellatif/Viewmux"

  depends_on :macos

  app "viewmux.app"

  # The release build is not notarized, so Gatekeeper would refuse it. Drop this once it is.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/viewmux.app"]
  end

  zap trash: [
    "~/Library/Application Support/io.github.anisabdellatif.Viewmux",
    "~/Library/Caches/io.github.anisabdellatif.Viewmux",
    "~/Library/Preferences/io.github.anisabdellatif.Viewmux.plist",
  ]
end
