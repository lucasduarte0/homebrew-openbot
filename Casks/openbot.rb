cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.88.0"
  sha256 arm:   "844d4fb6224fbbf4302bf953630d6866abf413440bf00b0c36a1efe25ab389fe",
         intel: "9144d193966a08930c2410c625e4ff8b08ccf2280576eb3f34b5adf28a1e6dcf"

  url "https://github.com/nightly-labs/openbot/releases/download/v#{version}/OpenBot-#{version}-#{arch}.dmg"
  name "OpenBot"
  desc "Local-first desktop workspace for AI teammates"
  homepage "https://openbot.run/"

  auto_updates true
  depends_on macos: :ventura

  app "OpenBot.app"
end
