# dreadloop's Homebrew tap

[Homebrew](https://brew.sh) casks for my Mac apps. All three need an Apple Silicon Mac.

| App | What it does | Minimum macOS |
| --- | --- | --- |
| [Vauta](https://github.com/dreadloop/Vauta) | Edits MP3, M4A, and FLAC tags | 11 |
| [LUFSpot](https://github.com/dreadloop/LUFSpot) | Normalizes MP3 loudness without re-encoding | 14 |
| [mpv Launcher](https://github.com/dreadloop/mpv-launcher) | Opens files, folders, and URLs in [mpv](https://mpv.io) | 14 |

## Install

```sh
brew install --cask dreadloop/tap/vauta
brew install --cask dreadloop/tap/lufspot
brew install --cask dreadloop/tap/mpv-launcher
```

Use the full name, including `dreadloop/tap/`. Homebrew then adds the tap and
[trusts](https://docs.brew.sh/Tap-Trust) only that app.

mpv Launcher also installs Homebrew's `mpv` if you don't have it.

## First launch

The apps are ad hoc signed and not notarized by Apple, so macOS may block them. If you
trust the app:

1. Try to open it, then dismiss the warning.
2. Open **System Settings → Privacy & Security**.
3. Scroll to **Security** and choose **Open Anyway**.

On macOS 11 and 12, use **System Preferences → Security & Privacy → General** instead.

macOS may ask again after an update. See
[Apple's instructions](https://support.apple.com/en-us/102445).

## Update

Save your edits in Vauta first. From 1.4.4, Homebrew quits Vauta for you, and Vauta asks
about unsaved edits. If you don't answer within 10 seconds, Homebrew carries on and replaces
the app while it is still open. Quit Vauta 1.4.3 and earlier yourself.

Quit LUFSpot first too. Updating it during a run can make that run fail.

```sh
brew update
brew upgrade --cask dreadloop/tap/vauta
```

## Uninstall

Save your edits and quit the app first.

```sh
brew uninstall --cask dreadloop/tap/vauta
```

Add `--zap` to also move the app's settings and history to the Trash. For Vauta, this
includes the records it uses to recover an interrupted save or filename rename. If one was
interrupted, open Vauta and let it recover before you use `--zap`. For mpv Launcher, quit
any playing mpv windows first.

## How the casks stay current

The [Update casks](.github/workflows/update-casks.yml) workflow checks the apps' GitHub
releases once a day. For each new release it updates the cask, audits it, test-installs the
app, and pushes the change here. If something fails, it leaves that cask alone and the run
fails.

To pick up a release right away, run the workflow by hand:

```sh
gh workflow run update-casks.yml --repo dreadloop/homebrew-tap
```
