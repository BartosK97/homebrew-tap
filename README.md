# Homebrew Tap

Homebrew tap for small native macOS menu-bar apps by [bytebased Studio](https://bytebased.at).

| App | Description | Install |
|---|---|---|
| [DisplayManage](https://github.com/BartosK97/display-manage-mac) | Control external monitor brightness via DDC/CI, with a daily auto-dim schedule and brightness keys (Apple Silicon) | `brew install --cask --no-quarantine bartosk97/tap/displaymanage` |
| [Dead Process Mate](https://github.com/BartosK97/dead-process-mate) | Watch and kill leftover Node/dev processes | `brew install --cask --no-quarantine bartosk97/tap/dead-process-mate` |

## Notes

- `--no-quarantine` is needed because these builds are signed but not notarized
  yet, so they launch without a Gatekeeper prompt.
- On **Homebrew 6+** you'll be asked to trust the tap once — run the
  `brew trust bartosk97/tap` command it prints, then re-run the install.

## Update / uninstall

```bash
brew upgrade --cask displaymanage
brew uninstall --cask displaymanage
```

Same for `dead-process-mate`.
