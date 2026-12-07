cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.86.0"
  sha256 arm:   "875b10116bd8b82e96262161766b8168f94bdc9b5dbe237735106c69b747c18a",
         intel: "6c640af9887cd4cf76df5b6dea569968d741fedddcd6d739bbcbc5b08a4eda38"

  url "https://github.com/nightly-labs/openbot/releases/download/v#{version}/OpenBot-#{version}-#{arch}.dmg"
  name "OpenBot"
  desc "Local-first desktop workspace for AI teammates"
  homepage "https://openbot.run/"

  auto_updates true
  depends_on macos: :ventura

  app "OpenBot.app"
end
