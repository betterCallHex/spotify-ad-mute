# spotify-ad-mute

Mutes the Spotify desktop app on macOS while an ad plays, then restores your volume.

It checks Spotify once a second through AppleScript; ads report a `spotify:ad:` URL.

## Install

```sh
./install.sh
```

Allow the Automation prompt to control Spotify if macOS shows one.

## Uninstall

```sh
launchctl bootout gui/$(id -u)/local.spotify-ad-mute
rm ~/Library/LaunchAgents/local.spotify-ad-mute.plist ~/.local/bin/spotify-ad-mute.sh
```
