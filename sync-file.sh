#!/usr/bin/env bash

set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

configs=(
  bspwm cava clipcat dunst fastfetch gtk-3.0 gtk-4.0 kitty matugen
  mpd mpv niri nvim polybar rofi qt6ct spicetify yazi zed
)

for config in "${configs[@]}"; do
  if [[ ! -d "$HOME/.config/$config" ]]; then
    printf 'Skipping missing %s\n' "$config"
    continue
  fi

  if [[ $config == mpd ]]; then
    rsync -a --delete --delete-excluded \
      --exclude=socket --exclude=log --exclude=mpd.db --exclude=mpdstate \
      "$HOME/.config/$config/" "$config/"
  elif [[ $config == niri ]]; then
    rsync -a --delete --exclude=rescue --exclude=systemd "$HOME/.config/$config/" "$config/"
  else
    rsync -a --delete "$HOME/.config/$config/" "$config/"
  fi
  printf 'Synced %s\n' "$config"
done

if [[ -f "$HOME/.config/starship.toml" ]]; then
  rsync -a "$HOME/.config/starship.toml" starship.toml
  printf 'Synced starship.toml\n'
else
  printf 'Skipping missing starship.toml\n'
fi

redact() {
  local file
  for file in "$@"; do
    [[ -f $file ]] || continue
    sed -i -E 's/("[^"]*(api[-_]?key|token|secret|password|authorization)"[[:space:]]*:[[:space:]]*)"[^"]*"/\1"REDACTED"/gI' "$file"
  done
}
redact zed/*.json
if [[ -f bspwm/bin/Weather ]]; then
  sed -i -E 's/^(KEY=)"[^"]*"/\1"REDACTED"/' bspwm/bin/Weather
fi
./check-secrets.sh
