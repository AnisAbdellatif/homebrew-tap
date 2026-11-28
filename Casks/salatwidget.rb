cask "salatwidget" do
  version "1.1.2"
  sha256 "f70d4ebd8ea82aff6f078c1e94c45d66ff084954743e0dad0ed1ced4981ac3d8"

  url "https://github.com/AnisAbdellatif/SalatWidget/releases/download/v#{version}/SalatWidget-#{version}.dmg"
  name "SalatWidget"
  desc "Next prayer and countdown in the menu bar, from your mosque's Mawaqit timetable"
  homepage "https://github.com/AnisAbdellatif/SalatWidget"

  depends_on macos: :sonoma

  app "SalatWidget.app"

  # Releases are Developer ID signed and notarized, so Gatekeeper accepts them. Uncomment only if a
  # release ships ad-hoc signed (release CI without the signing secrets):
  # postflight_steps do
  #   run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "SalatWidget.app"], base: :appdir
  # end

  zap trash: [
    "~/Library/Application Support/SalatWidget",
    "~/Library/Preferences/com.anisabdellatif.SalatWidget.plist",
  ]
end
