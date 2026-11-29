# epaxpax/homebrew-tap

Homebrew casks for my macOS apps.

| Cask | App |
|---|---|
| `gdesk` | [GDesk](https://epaxpax.github.io/gdesk/): native desktop app for Google Workspace (Calendar, Gmail, Chat, Meet, Drive) |
| `transmission-remote-gui-macos` | [Transmission Remote GUI](https://epaxpax.github.io/transmission-remote-gui/): native remote GUI for the Transmission daemon |

## Install

Homebrew asks you to trust third-party taps once:

```sh
brew trust epaxpax/tap
brew install --cask epaxpax/tap/gdesk
brew install --cask epaxpax/tap/transmission-remote-gui-macos
```

Upgrade with `brew upgrade --cask <name>`.

The apps are not notarized. The casks remove the download quarantine after install, so they start
without a Gatekeeper prompt.
