<img src="files-double-doc.png" width="200" alt="">

# Files Double Doc

Opens **two** Files windows side by side on [Omarchy](https://omarchy.org), so
you can move files from one folder to another without opening the file manager
twice.

## Install

```bash
git clone https://github.com/clarkesp/omarchy-double-doc.git
cd omarchy-double-doc
./install.sh
```

It installs into your home folder only, with no `sudo`.

## Use

Open the app launcher (`Super + Alt + Space`), type `files double`, and press
Enter.

If the workspace you are on already has windows, it switches to an empty
workspace first, so the two Files windows always get half the screen each.

From a terminal you can also pick the folders:

```bash
files-double-doc ~/Downloads ~/Documents
```

### Optional shortcut

Add this to `~/.config/hypr/bindings.lua`, with any free key combination:

```lua
o.bind("SUPER + ALT + D", "Files Double Doc", os.getenv("HOME") .. "/.local/bin/files-double-doc")
```

## Uninstall

```bash
./install.sh --remove
```

## Requirements

An Omarchy version that uses Folio as its file manager. Everything else it
needs (Hyprland, uwsm, jq) ships with Omarchy.

## License

MIT
