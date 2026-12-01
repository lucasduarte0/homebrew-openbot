# OpenBot Homebrew tap

This community-maintained tap installs OpenBot Desktop for Apple Silicon and Intel Macs using CopilotKit's official DMGs from [GitHub Releases](https://github.com/CopilotKit/OpenBot/releases).

## Install

```sh
brew tap lucasduarte0/openbot
brew trust --cask lucasduarte0/openbot/openbot
brew install --cask lucasduarte0/openbot/openbot
```

The trust command authorizes only this cask on Homebrew versions that require explicit trust for third-party taps.

## Updates

[GitHub Actions](https://github.com/lucasduarte0/homebrew-openbot/actions/workflows/update-openbot.yml) checks for a new stable upstream release daily and updates the cask when both macOS DMGs and their SHA-256 checksums are available. You can also run it manually from the Actions tab. GitHub may disable scheduled workflows on public repositories after 60 days without repository activity. If that happens, re-enable the workflow from the Actions tab.

To upgrade through Homebrew, including casks with an in-app updater, run:

```sh
brew update
brew upgrade --cask --greedy lucasduarte0/openbot/openbot
```

To check for a new release locally without installing OpenBot, run `python3 scripts/update_cask.py` from the tap checkout, then inspect `git diff -- Casks/openbot.rb`.
