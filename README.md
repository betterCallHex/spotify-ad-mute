# spotify-ad-mute

Lowers the Spotify desktop app to 20% of your volume while an ad plays, then restores it. Change `adVolumePercent` in `spotify-ad-mute.swift` to pick another level (0 mutes).

It asks Spotify for the current track's URL once a second; ads report a `spotify:ad:` URL. Spotify posts no track-change notification when an ad starts, so it has to ask.

## Install

```sh
brew trust --tap betterCallHex/tap
brew install betterCallHex/tap/spotify-ad-mute
brew services start spotify-ad-mute
```

Homebrew 7+ only loads third-party taps you trust; skip the first line on older Homebrew.

Without Homebrew, run `./install.sh` from a clone; it needs the Xcode Command Line Tools (`xcode-select --install`).

Allow the Automation prompt to control Spotify if macOS shows one.

## Uninstall

```sh
brew services stop spotify-ad-mute && brew uninstall spotify-ad-mute
```

Installed with `install.sh`:

```sh
launchctl bootout gui/$(id -u)/local.spotify-ad-mute
rm ~/Library/LaunchAgents/local.spotify-ad-mute.plist ~/.local/bin/spotify-ad-mute
```
