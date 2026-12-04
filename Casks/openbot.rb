cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.84.0"
  sha256 arm:   "f969da77f652ead231e4d0d72bc8038488d8b440556613405db20dd9fc4c1fb4",
         intel: "f884c0aa3cd3fdb56531cfd95abb07bf29cb3d916fd65d0659ebad5b5f33a13c"

  url "https://github.com/nightly-labs/openbot/releases/download/v#{version}/OpenBot-#{version}-#{arch}.dmg"
  name "OpenBot"
  desc "Local-first desktop workspace for AI teammates"
  homepage "https://openbot.run/"

  auto_updates true
  depends_on macos: :ventura

  app "OpenBot.app"
end
