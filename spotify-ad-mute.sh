#!/bin/zsh
state_file="$HOME/.spotify-ad-mute-volume"

spotify() { osascript -e "tell application \"Spotify\" to $1" 2>/dev/null }

while true; do
  if pgrep -xq Spotify; then
    url=$(spotify 'return spotify url of current track')
    if [[ $url == spotify:ad:* ]]; then
      if [[ ! -f $state_file ]]; then
        spotify 'return sound volume' > "$state_file"
        spotify 'set sound volume to 0'
        echo "$(date '+%F %T') ad detected, muted"
      fi
    elif [[ -n $url && -f $state_file ]]; then
      spotify "set sound volume to $(<"$state_file")"
      rm -f "$state_file"
      echo "$(date '+%F %T') ad over, volume restored"
    fi
  fi
  sleep 1
done
