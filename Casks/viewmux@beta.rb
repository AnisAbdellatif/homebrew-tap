cask "viewmux@beta" do
  version "0.1.0-beta.4"
  sha256 "d0c02de8c71f056eefbfff0676b79e1cea606c38f40a775e4081dbab800b00f7"

  url "https://github.com/AnisAbdellatif/Viewmux/releases/download/v#{version}/viewmux-#{version}-macos-universal.dmg"
  name "Viewmux (Beta)"
  desc "Beta of the desktop player for YouTube and Kick"
  homepage "https://github.com/AnisAbdellatif/Viewmux"

  depends_on :macos

  app "Viewmux.app"

  zap trash: [
    "~/Library/Application Support/io.github.anisabdellatif.Viewmux",
    "~/Library/Caches/io.github.anisabdellatif.Viewmux",
    "~/Library/Preferences/io.github.anisabdellatif.Viewmux.plist",
  ]
end
