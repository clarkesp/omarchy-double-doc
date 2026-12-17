<p align="center">
  <a href="https://grmlin.org"><img src="grmlin-logo.png" width="140" alt="Grmlin, free and open-source starter kits and tools" /></a>
</p>

<h1 align="center">Files Double Doc</h1>

<p align="center">
  Two file manager windows side by side on Omarchy, in one step.<br />
  Free and open source (MIT), from <a href="https://grmlin.org">Grmlin</a>.<br />
  Made by <a href="https://github.com/clarkesp">clarkesp</a> on GitHub.
</p>

Opens **two** Files windows side by side on [Omarchy](https://omarchy.org), so
you can move files from one folder to another without opening the file manager
twice.

![Two Files windows side by side, opened from the folder icon in the bar](preview.png)

## Overview

| | |
|---|---|
| **What it does** | Opens two Folio windows, each on half the screen |
| **Who it is for** | Omarchy users who move or copy files between folders |
| **Needs** | Omarchy with Folio, its file manager |
| **Built with** | A small Bash script, and QML for the bar button |
| **Price** | Free. No account, no tracking, no paid version |
| **License** | MIT |

## Install

### Bar button (Omarchy plugin)

```sh
omarchy plugin add https://github.com/clarkesp/omarchy-double-doc.git --enable
```

A folder icon appears on the right of the bar.

### App launcher entry (optional)

```bash
git clone https://github.com/clarkesp/omarchy-double-doc.git
cd omarchy-double-doc
./install.sh
```

It installs into your home folder only, with no `sudo`. You can use either
one, or both.

## Use

Click the folder icon in the bar. Or, with the launcher entry, open the app
launcher (`Super + Alt + Space`), type `files double`, and press Enter.

If the workspace you are on already has windows, it switches to an empty
workspace first, so the two Files windows always get half the screen each.

With the launcher entry installed, you can also pick the folders from a
terminal:

```bash
files-double-doc ~/Downloads ~/Documents
```

### Optional shortcut

With the launcher entry installed, add this to `~/.config/hypr/bindings.lua`, with any free key combination:

```lua
o.bind("SUPER + ALT + D", "Files Double Doc", os.getenv("HOME") .. "/.local/bin/files-double-doc")
```

## Remove

The bar button:

```sh
omarchy plugin remove io.github.clarkesp.files-double-doc
```

The launcher entry, from the cloned folder:

```bash
./install.sh --remove
```

## Dependencies

An Omarchy version with Folio as its file manager and plugin support in the
bar. Everything it uses (Folio, Hyprland, uwsm, jq) ships with Omarchy, and it
installs nothing else. It never uses the network or `sudo`, and it doesn't
change your settings.

## More from Grmlin

This tool is made by [clarkesp](https://github.com/clarkesp), the person behind [Grmlin](https://grmlin.org): free, open-source
starter kits for people building software on their own. Everything is MIT
licensed, with no paid tier.

- **[SaaS starter kit](https://grmlin.org)**: a free, open-source SaaS
  boilerplate on React Router, Bun and Tailwind CSS, with auth, billing
  (Stripe, Paddle or Polar), teams and a back office, for a one-person SaaS.
- **[React Native starter kits](https://grmlin.org/react-native-starter-kits)**:
  free Expo app templates for e-commerce, food delivery, fitness, banking,
  travel, meditation, learning and AI chat.
- **UI kits**: [Grmlin UI](https://ui.grmlin.org), React components on Base UI
  and Tailwind CSS in the style of shadcn/ui, and
  [Grmlin React Native](https://react-native.grmlin.org), components for Expo
  and NativeWind.

All the code: [grmlinjs/grmlin-kit-live-n-public](https://github.com/grmlinjs/grmlin-kit-live-n-public).

Other free Omarchy tools:

- [CPU Boss](https://github.com/clarkesp/omarchy-cpu-boss-app): keeps the CPU from hitting 100 °C, with a temperature guard
- [CPU Boss bar widget](https://github.com/clarkesp/omarchy-cpu-boss-plugin): the CPU temperature and power profiles in the Omarchy bar
- [Omarchy Everything](https://github.com/clarkesp/omarchy-everything): the whole machine in one drop-down: vitals, caches, packages

## License

The code is [MIT](LICENSE): free to use, change, share and sell.
The Grmlin name, logo and mascot are not part of that license; see
[Grmlin's brand rules](https://github.com/grmlinjs/grmlin-kit-live-n-public/blob/main/TRADEMARKS.md).
