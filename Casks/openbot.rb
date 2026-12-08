cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.87.0"
  sha256 arm:   "ab8925fb20c442c746efbe48b13fc4371f29802d46ce88b9e922a702c3ce22eb",
         intel: "e7fc3e17c09f782a76d19ec86da36f649a3c5501dd7b2e5204e2789dd568666e"

  url "https://github.com/nightly-labs/openbot/releases/download/v#{version}/OpenBot-#{version}-#{arch}.dmg"
  name "OpenBot"
  desc "Local-first desktop workspace for AI teammates"
  homepage "https://openbot.run/"

  auto_updates true
  depends_on macos: :ventura

  app "OpenBot.app"
end
