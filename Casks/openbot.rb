cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.81.3"
  sha256 arm:   "63eb8539224a0327e39985fb7be6610d32fee0752d3db713fa5964b602cf488e",
         intel: "5d68f3e590d9c9a23102df94a6ca4f6064125c90d8345511e3b0817b74983d76"

  url "https://github.com/nightly-labs/openbot/releases/download/v#{version}/OpenBot-#{version}-#{arch}.dmg"
  name "OpenBot"
  desc "Local-first desktop workspace for AI teammates"
  homepage "https://openbot.run/"

  auto_updates true
  depends_on macos: :ventura

  app "OpenBot.app"
end
