# MouseKey_JIS_Layout

Mouse keys for the HHKB Hybrid JIS keyboard, using [kanata](https://github.com/jtroo/kanata). One config file works on Linux and Windows.

![HHKB JIS layout with the mouse keys highlighted](docs/layout.png)

Hold **CapsLock**, then:

- Arrow keys or W/A/S/D = move the pointer
- Q or `ro` (the key left of Up) = left click, hold it to drag
- E or Right Shift = right click

Release CapsLock and every key is normal again. CapsLock never toggles from its own key; press both Shift keys together for real CapsLock.

## Linux

Tested on Fedora Workstation 44 with GNOME 50.6 (Wayland), kanata 1.13.0, keyboard connected over USB.

```sh
./linux/install.sh
```

This downloads kanata to `~/.local/bin` if missing, adds you to the `input` and `uinput` groups (asks for sudo), installs a udev rule, and enables a systemd user service. kanata starts right away, with no need to log out, and then at every login.

To try it without the service: `kanata --cfg kanata/hhkb_jis.kbd` (Ctrl+Space+Esc on the keyboard quits kanata).

Only the keyboard named `PFU Limited HHKB-Hybrid` is grabbed, which is the USB name. Over Bluetooth the name differs: find it with `kanata --list` and add it to `linux-dev-names-include` in the config.

## Windows

Not tested yet. Download `windows-binaries-x64.zip` from the kanata releases page and run:

```
kanata_windows_tty_winIOv2_x64.exe --cfg kanata\hhkb_jis.kbd
```

## Speed

Edit `tick` and `dist` in `kanata/hhkb_jis.kbd`: the pointer moves `dist` pixels every `tick` milliseconds. The OS applies its own pointer acceleration on top, so tune by feel.

## Legacy

`legacy/` holds the original AutoHotkey script (CapsLock toggle, Windows only).
