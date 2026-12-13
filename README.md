# spotify-ad-mute

Lowers the Spotify desktop app to 20% of your volume while an ad plays, then restores it. Change `adVolumePercent` in `spotify-ad-mute.swift` to pick another level (0 mutes).

It sleeps until Spotify announces a track change, then asks Spotify for the track's URL; ads report a `spotify:ad:` URL.

## Install

Needs the Xcode Command Line Tools (`xcode-select --install`).

```sh
./install.sh
```

Allow the Automation prompt to control Spotify if macOS shows one.

## Uninstall

```sh
launchctl bootout gui/$(id -u)/local.spotify-ad-mute
rm ~/Library/LaunchAgents/local.spotify-ad-mute.plist ~/.local/bin/spotify-ad-mute
```
