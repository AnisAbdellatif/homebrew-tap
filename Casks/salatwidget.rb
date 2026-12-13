cask "salatwidget" do
  version "1.1.4"
  sha256 "f1428225a938208921e25d2280e26dc93569f04204c154118bf66700b4443fb6"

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
