#!/bin/zsh
state_file="$HOME/.spotify-ad-mute-volume"
ad_volume_percent=20

spotify() { osascript -e "tell application \"Spotify\" to $1" 2>/dev/null }

while true; do
  if pgrep -xq Spotify; then
    url=$(spotify 'return spotify url of current track')
    if [[ $url == spotify:ad:* ]]; then
      if [[ ! -f $state_file ]]; then
        volume=$(spotify 'return sound volume')
        echo $volume > "$state_file"
        spotify "set sound volume to $(( volume * ad_volume_percent / 100 ))"
        echo "$(date '+%F %T') ad detected, volume lowered"
      fi
    elif [[ -n $url && -f $state_file ]]; then
      spotify "set sound volume to $(<"$state_file")"
      rm -f "$state_file"
      echo "$(date '+%F %T') ad over, volume restored"
    fi
  fi
  sleep 1
done
