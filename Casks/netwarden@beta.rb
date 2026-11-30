cask "netwarden@beta" do
  version "0.1.1-beta.13"
  sha256 "d96a687ecc4fed603759012fbcb79076a7a66600d97057a3a8ee428c7e77ca85"

  url "https://github.com/AnisAbdellatif/netwarden/releases/download/v#{version}/NetWarden-#{version}-macos.zip"
  name "NetWarden"
  desc "Per-app network monitor, firewall and bandwidth limiter"
  homepage "https://github.com/AnisAbdellatif/netwarden"

  conflicts_with cask: "netwarden"
  depends_on macos: :ventura

  app "NetWarden.app"

  zap trash: [
    "~/Library/Application Support/NetWarden",
    "~/Library/Caches/me.anisabdellatif.netwarden",
  ]
end
