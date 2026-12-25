<p align="center">
  <img src="docs/icon.png" width="128" alt="QBlocker icon: a keyboard key with a Q drawn like a prohibited sign">
</p>

<h1 align="center">QBlocker</h1>

<p align="center">
  Stops ⌘Q from quitting your Mac apps by accident.<br>
  A tiny menu bar app that installs no driver and never goes online.
</p>

<p align="center">
  <b>English</b> · <a href="README.tr.md">Türkçe</a>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT license"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-black?logo=apple" alt="macOS 14 or later">
</p>

<p align="center">
  <a href="https://asilturkmen.com"><img src="docs/asilturkmen.svg" height="44" alt="asilturkmen.com"></a>
  &nbsp;
  <a href="https://buymeacoffee.com/turkmenasil"><img src="docs/buy-me-a-coffee.png" height="44" alt="Buy me a coffee"></a>
</p>

<br>

Q sits right between Tab and W. One slip on the way to ⌘Tab or ⌘W, and the app you were using is gone.
With QBlocker running, ⌘Q does nothing.

<p align="center">
  <img src="docs/menu.png" width="199" alt="QBlocker menu: Block ⌘Q, Hold for 1 Second to Quit, Open at Login, Quit QBlocker">
</p>

- **Works in every app,** including in full screen, in Mission Control and in password fields.
- **Still want to quit with the keyboard?** Turn on *Hold for 1 Second to Quit*; short presses stay blocked.
- **Covers the ⌘Tab switcher too.** This part needs the Accessibility permission, and it's optional.
- **Leaves other shortcuts alone:** ⇧⌘Q (log out), ⌃⌘Q (lock screen) and ⌥⌘Q work as usual.

## Install

You need macOS 14 or later, and Xcode 16 or later (or the matching Command Line Tools).

```sh
git clone https://github.com/Asilturkmen/QBlocker.git
cd QBlocker
Tools/install.sh
```

The script builds the app, signs it, installs it to `/Applications` and starts it. From then on
QBlocker opens when you log in; you can turn that off in its menu.

To update, run `git pull` and then the script again. Without an Apple developer certificate, you'll
need to grant the Accessibility permission again after each update.

Developed and tested on macOS 27 on an Apple silicon Mac.

## How it works

1. **System hotkey.** QBlocker registers ⌘Q as its own hotkey with `RegisterEventHotKey`, so macOS
   hands the press to QBlocker instead of the app in front. No permission needed.
2. **Key tap.** Hotkeys don't fire while the ⌘Tab switcher is open or while fn is held. If you grant the
   Accessibility permission, an event tap stops those presses. It only checks whether a key is ⌘Q and
   records nothing.

**Known limit:** macOS hides key presses from apps while a password field is focused. If you open the
⌘Tab switcher in that moment and press Q, the selected app still quits.

## Uninstall

Choose **Quit QBlocker** from the menu, then move `/Applications/QBlocker.app` to the Trash.

## About

Made by **[Asil Türkmen](https://asilturkmen.com)**. My other projects are at
[asilturkmen.com/projects](https://asilturkmen.com/projects). If QBlocker saved your work, you can
[buy me a coffee](https://buymeacoffee.com/turkmenasil).

## License

[MIT](LICENSE). Use it, change it, share it, sell it; just keep the license text.
