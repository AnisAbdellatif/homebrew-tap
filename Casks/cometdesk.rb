cask "cometdesk" do
  version "0.1.2"
  sha256 "1c57757f8fd5608b03ef843440641648b42f53c9b4070c97bae812324eb5f960"

  url "https://github.com/AnisAbdellatif/cometdesk/releases/download/v#{version}/CometDesk-#{version}-arm64.dmg"
  name "CometDesk"
  desc "Native macOS console for GL.iNet Comet KVM"
  homepage "https://github.com/AnisAbdellatif/cometdesk"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "CometDesk.app"

  # Releases are Developer ID signed and notarized, so Gatekeeper accepts them. Uncomment only if a
  # release ships ad-hoc signed (release CI without the signing secrets):
  # postflight_steps do
  #   run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "CometDesk.app"], base: :appdir
  # end

  zap trash: "~/Library/Preferences/rs.cometdesk.console.plist"
end
