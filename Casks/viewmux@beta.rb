cask "viewmux@beta" do
  version "0.1.0-beta.3"
  sha256 "91e404f1ae31e6f6f39fd74c86d15115e08f403e38c831c2e87cf94f80462b75"

  url "https://github.com/AnisAbdellatif/Viewmux/releases/download/v#{version}/viewmux-#{version}-macos-universal.dmg"
  name "Viewmux (Beta)"
  desc "Beta of the desktop player for YouTube and Kick"
  homepage "https://github.com/AnisAbdellatif/Viewmux"

  depends_on :macos

  app "viewmux.app"

  zap trash: [
    "~/Library/Application Support/io.github.anisabdellatif.Viewmux",
    "~/Library/Caches/io.github.anisabdellatif.Viewmux",
    "~/Library/Preferences/io.github.anisabdellatif.Viewmux.plist",
  ]
end
