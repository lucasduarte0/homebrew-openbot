# OpenBot Homebrew tap

This community-maintained tap installs Nightly Labs' OpenBot Desktop on Apple Silicon and Intel Macs running macOS 13 or newer. Homebrew downloads the official DMGs from [Nightly Labs' GitHub Releases](https://github.com/nightly-labs/openbot/releases).

## Install

```sh
brew tap lucasduarte0/openbot
brew trust --cask lucasduarte0/openbot/openbot
brew install --cask lucasduarte0/openbot/openbot
```

The trust command authorizes only this cask on Homebrew versions that require explicit trust for third-party taps.

If you installed CopilotKit's OpenBot from this tap when it pointed to that project, run `brew update` and `brew uninstall --cask lucasduarte0/openbot/openbot` before installing Nightly Labs' OpenBot. Both apps use the name `OpenBot.app`.

## Updates

[GitHub Actions](https://github.com/lucasduarte0/homebrew-openbot/actions/workflows/update-openbot.yml) checks for a new stable upstream release daily and updates the cask when both macOS DMGs and their SHA-256 checksums are available. You can also run it manually from the Actions tab. GitHub may disable scheduled workflows on public repositories after 60 days without repository activity. If that happens, re-enable the workflow from the Actions tab.

To upgrade through Homebrew, including casks with an in-app updater, run:

```sh
brew update
brew upgrade --cask --greedy lucasduarte0/openbot/openbot
```

To check for a new release locally without installing OpenBot, run `python3 scripts/update_cask.py` from the tap checkout, then inspect `git diff -- Casks/openbot.rb`.
