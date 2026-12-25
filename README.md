<p align="center">
  <picture>
    <source media="(max-width: 600px)" srcset="docs/hero-mobile.svg">
    <img src="docs/hero.svg" width="100%" alt="QBlocker, a tiny menu bar app for Mac. You pressed ⌘Q. Nothing happened. On a red keyboard, the white Q key between Tab and W is drawn like a prohibited sign.">
  </picture>
</p>

<p align="center">
  <a href="https://asilturkmen.com"><img src="docs/asilturkmen.svg" height="44" alt="asilturkmen.com"></a>
  &nbsp;
  <a href="https://buymeacoffee.com/turkmenasil"><img src="docs/buy-me-a-coffee.png" height="44" alt="Buy me a coffee"></a>
</p>

<p align="center">
  <b>English</b> · <a href="README.tr.md">Türkçe</a>
</p>

Q sits right between Tab and W. One slip on the way to ⌘Tab or ⌘W, and the app you were using is gone.
**With QBlocker running, ⌘Q does nothing.** It installs no driver and never goes online.

## Install

You need macOS 14 or later, and Xcode 16 or later (or the matching Command Line Tools).

```sh
git clone https://github.com/Asilturkmen/QBlocker.git
cd QBlocker
Tools/install.sh
```

The script builds the app, signs it, installs it to `/Applications` and starts it. From then on
QBlocker opens when you log in. Everything else is in its menu:

<p align="center">
  <img src="docs/menu.png" width="420" alt="The QBlocker menu, opened from the Q icon in the menu bar: Block ⌘Q, Hold for 1 Second to Quit, Open at Login, Quit QBlocker">
</p>

Still want to quit with the keyboard now and then? Turn on *Hold for 1 Second to Quit*. Short presses
stay blocked.

## What each shortcut does

| You press | With QBlocker running |
|---|---|
| ⌘Q | Nothing. Also in full screen, in Mission Control and in password fields |
| Q in the ⌘Tab switcher | Nothing, if you grant the Accessibility permission |
| fn+⌘Q | Nothing, if you grant the Accessibility permission |
| ⇧⌘Q, ⌃⌘Q, ⌥⌘Q | Work as usual |

**Known limit:** macOS hides key presses from apps while a password field is focused. If you open the
⌘Tab switcher in that moment and press Q, the selected app still quits.

## How it works

1. **System hotkey.** QBlocker registers ⌘Q as its own hotkey with `RegisterEventHotKey`, so macOS
   hands the press to QBlocker instead of the app in front. No permission needed.
2. **Key tap.** Hotkeys don't fire while the ⌘Tab switcher is open or while fn is held. If you grant the
   Accessibility permission, an event tap stops those presses. It only checks whether a key is ⌘Q and
   records nothing.

Developed and tested on macOS 27 on an Apple silicon Mac.

## Update and uninstall

To update, run `git pull` in the `QBlocker` folder and then `Tools/install.sh` again. Without an Apple
developer certificate, you'll need to grant the Accessibility permission again after each update.

To uninstall, choose **Quit QBlocker** from the menu, then move `/Applications/QBlocker.app` to the Trash.

## Made by

**[Asil Türkmen](https://asilturkmen.com)**. My other projects are at
[asilturkmen.com/projects](https://asilturkmen.com/projects). If QBlocker saved your work, you can
[buy me a coffee](https://buymeacoffee.com/turkmenasil).

## License

[MIT](LICENSE). Use it, change it, share it, sell it; just keep the license text.
