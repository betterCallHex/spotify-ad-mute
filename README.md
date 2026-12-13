# spotify-ad-mute

Lowers the Spotify desktop app to 20% of your volume while an ad plays, then restores it. Change `ad_volume_percent` in `spotify-ad-mute.sh` to pick another level (0 mutes).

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
