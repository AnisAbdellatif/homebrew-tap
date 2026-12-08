cask "cometdesk" do
  version "0.1.3"
  sha256 "6948f5617f7481f10c3fc12673ce115b5f61ce44528b4544b5edd7e7f542e2ec"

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
