cask "parabole" do
  version "0.2.2"
  sha256 "56472b201fe10d8243b26e51bb2fb8086060ba95675e79ec571b60d5971f08dc"

  url "https://github.com/AnisAbdellatif/parabole/releases/download/v#{version}/Parabole-#{version}-macos-arm64.dmg"
  name "Parabole"
  desc "IPTV player for M3U playlists and Xtream sources, playing through mpv"
  homepage "https://github.com/AnisAbdellatif/parabole"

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
