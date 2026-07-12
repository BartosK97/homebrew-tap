# Homebrew Tap

Homebrew tap for [Dead Process Mate](https://github.com/BartosK97/dead-process-mate) —
a tiny native macOS menu-bar app to watch and kill leftover Node/dev processes.

## Install

```bash
brew install --cask --no-quarantine bartosk97/tap/dead-process-mate
```

- `--no-quarantine` is needed because this build is ad-hoc signed (not notarized
  yet), so it launches without a Gatekeeper prompt.
- On **Homebrew 6+** you'll be asked to trust the tap once — run the
  `brew trust bartosk97/tap` command it prints, then re-run the install.

Then launch **Dead Process Mate** from Spotlight or `/Applications`, and allow
notifications when macOS asks.

## Update / uninstall

```bash
brew upgrade --cask dead-process-mate
brew uninstall --cask dead-process-mate
```
