#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
version=v1.13.0

if [ ! -x "$HOME/.local/bin/kanata" ]; then
  tmp="$(mktemp -d)"
  curl -sL -o "$tmp/kanata.zip" "https://github.com/jtroo/kanata/releases/download/$version/linux-binaries-x64.zip"
  unzip -q "$tmp/kanata.zip" -d "$tmp"
  install -Dm755 "$tmp/kanata_linux_x64" "$HOME/.local/bin/kanata"
  rm -rf "$tmp"
fi

sudo groupadd --system --force uinput
sudo usermod -aG input,uinput "$USER"
sudo install -m644 "$repo/linux/99-uinput.rules" /etc/udev/rules.d/99-uinput.rules
sudo udevadm control --reload-rules
sudo modprobe uinput # the rule only applies to /dev/uinput once the module is loaded
sudo udevadm trigger --subsystem-match=misc --sysname-match=uinput

# symlink, so edits to the repo config apply on the next service restart
mkdir -p "$HOME/.config/kanata" "$HOME/.config/systemd/user"
ln -sfn "$repo/kanata/hhkb_jis.kbd" "$HOME/.config/kanata/hhkb_jis.kbd"
install -m644 "$repo/linux/kanata.service" "$HOME/.config/systemd/user/kanata.service"
systemctl --user daemon-reload
systemctl --user enable kanata.service

if id -Gn | grep -qw input && id -Gn | grep -qw uinput; then
  systemctl --user restart kanata.service
else
  # this login session predates the group change; sg applies the groups to one command,
  # so kanata can run now and kanata.service takes over from the next login
  systemd-run --user --quiet --collect --unit=kanata-until-relogin \
    sg input -c "sg uinput -c '$HOME/.local/bin/kanata --cfg $HOME/.config/kanata/hhkb_jis.kbd'"
fi

echo "kanata is running. It starts by itself at every login."
