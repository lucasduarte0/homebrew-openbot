cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.85.0"
  sha256 arm:   "e272252d617f71a94708f9b4d76cfc73535c6980b86f7fa4fefc80cfd8ca53b4",
         intel: "3c3fdded0b840d2d4f1a4c90e7f3e71e79477c88ccad8f1a5742a6e8dfa4a039"

  url "https://github.com/nightly-labs/openbot/releases/download/v#{version}/OpenBot-#{version}-#{arch}.dmg"
  name "OpenBot"
  desc "Local-first desktop workspace for AI teammates"
  homepage "https://openbot.run/"

  auto_updates true
  depends_on macos: :ventura

  app "OpenBot.app"
end
