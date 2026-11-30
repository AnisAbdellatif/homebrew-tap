cask "netwarden@beta" do
  version "0.1.1-beta.12"
  sha256 "ed3b424e32c65c7e555fbe2e8107f4dad617a2bee0ccb1dfb4dfca92e1ad8ef7"

  url "https://github.com/AnisAbdellatif/netwarden/releases/download/v#{version}/NetWarden-#{version}-macos.zip"
  name "NetWarden"
  desc "Per-app network monitor, firewall and bandwidth limiter"
  homepage "https://github.com/AnisAbdellatif/netwarden"

  conflicts_with cask: "netwarden"
  depends_on macos: ">= :ventura"

  app "NetWarden.app"

  zap trash: [
    "~/Library/Application Support/NetWarden",
    "~/Library/Caches/me.anisabdellatif.netwarden",
  ]
end
