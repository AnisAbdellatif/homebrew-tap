cask "salatwidget" do
  version "1.1.3"
  sha256 "9e9ade1fd90f8140766db16158b8fa8e37280a9cbadd7fae688a1a438e924c12"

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
