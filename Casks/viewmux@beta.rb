cask "viewmux@beta" do
  version "0.1.0-beta.1"
  sha256 "92c7cd1994ae88823c6c7784f7b1817b47320b52bf300c7cf78880b72180ea1b"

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
