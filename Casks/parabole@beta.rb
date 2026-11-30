cask "parabole@beta" do
  version "0.3.0-beta.1"
  sha256 "e4fbc08b628fd18ac3fc6cbed9f07717cdd1743a8a3e2a1788ae0b1fc5805092"

  url "https://github.com/AnisAbdellatif/parabole/releases/download/v#{version}/Parabole-#{version}-macos-arm64.dmg"
  name "Parabole"
  desc "Beta of the IPTV player for M3U playlists and Xtream sources"
  homepage "https://github.com/AnisAbdellatif/parabole"

  conflicts_with cask: "parabole"
  depends_on arch: :arm64
  depends_on :macos

  app "Parabole.app"

  # Releases are Developer ID signed and notarized, so Gatekeeper accepts them. Uncomment only if a
  # release ships ad-hoc signed (release CI without the signing secrets):
  # postflight do
  #   system_command "/usr/bin/xattr",
  #                  args: ["-dr", "com.apple.quarantine", "#{appdir}/Parabole.app"]
  # end

  zap trash: [
    "~/Library/Application Support/dev.parabole.Parabole",
    "~/Library/Caches/dev.parabole.Parabole",
  ]
end
