cask "netwarden@beta" do
  version "0.1.1-beta.14"
  sha256 "519419e3f43f054d4c8fb1c2cfacdc4d126ef998404bd0d2bf10bb435ea50c5d"

  url "https://github.com/AnisAbdellatif/netwarden/releases/download/v#{version}/NetWarden-#{version}-macos.zip"
  name "NetWarden"
  desc "Per-app network monitor, firewall and bandwidth limiter"
  homepage "https://github.com/AnisAbdellatif/netwarden"

  conflicts_with cask: "netwarden"
  depends_on macos: :ventura

  app "NetWarden.app"

  # Deactivates the system extension and removes the proxy/filter configs; the app's own
  # data is left to . Doesn't fail the uninstall if the person declines approval.
  uninstall script: {
    executable: "#{appdir}/NetWarden.app/Contents/MacOS/NetWarden",
    args:       ["uninstall", "--yes", "--keep-data"],
    must_succeed: false,
  }

  zap trash: [
    "~/Library/Application Support/NetWarden",
    "~/Library/Caches/me.anisabdellatif.netwarden",
  ]
end
