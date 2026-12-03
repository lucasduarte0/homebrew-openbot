cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.82.0"
  sha256 arm:   "5e489d260ab14618ec867e07eddd92f69b5128a5c25ef82b3b15f5faded2ffc8",
         intel: "ed65b6cdd29b776a032cc6aff597ca7475a2cf99dfb3f590e95fd6d3d4cf7167"

  url "https://github.com/nightly-labs/openbot/releases/download/v#{version}/OpenBot-#{version}-#{arch}.dmg"
  name "OpenBot"
  desc "Local-first desktop workspace for AI teammates"
  homepage "https://openbot.run/"

  auto_updates true
  depends_on macos: :ventura

  app "OpenBot.app"
end
