cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "1.2.4"
  sha256 arm:   "48bcd13b8f566d8d158308369dedf9e9f62e16f57097b601963aa9071d9421d3",
         intel: "b6c4bc875125d1f0bec92c406a7672a7bcd9a198d0c4c4bfacb7f84d6dc6ed06"

  url "https://github.com/CopilotKit/OpenBot/releases/download/v#{version}/OpenBot-mac-#{arch}.dmg"
  name "OpenBot"
  desc "Personal AI coworker workspace"
  homepage "https://open.bot/"

  auto_updates true

  app "OpenBot.app"
end
