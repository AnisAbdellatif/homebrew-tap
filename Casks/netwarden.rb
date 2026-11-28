cask "netwarden" do
  version "0.1.0"
  sha256 "27faa6e5a037d477e8e61a0bfb4f633ff382f2395caaa4e4051e00a6765d1ba1"

  url "https://github.com/AnisAbdellatif/netwarden/releases/download/v#{version}/NetWarden-#{version}-macos.zip"
  name "NetWarden"
  desc "Per-app network monitor, firewall and bandwidth limiter"
  homepage "https://github.com/AnisAbdellatif/netwarden"

  depends_on macos: ">= :ventura"

  app "NetWarden.app"

  zap trash: [
    "~/Library/Application Support/NetWarden",
    "~/Library/Caches/me.anisabdellatif.netwarden",
  ]
end
