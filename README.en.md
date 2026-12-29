# NixOS + nix-darwin

[Polski](README.md) · **English**

Two computers share one Nix configuration. Both use Fish with Hydro, Yazi and
Neovim. Each machine has its own desktop and terminal.

| [ThinkPad T490](hosts/thinkpad/README.en.md) | [Mac mini M4](hosts/mac-mini/README.en.md) |
|:---:|:---:|
| [![NixOS with niri and Kitty](docs/images/thinkpad.png)](docs/images/thinkpad.png) | [![macOS with Ghostty](docs/images/mac-mini.jpg)](docs/images/mac-mini.jpg) |
| NixOS · niri · Noctalia · Kitty | macOS · nix-darwin · Ghostty |

## Getting started

For a fresh install, follow the [Mac](hosts/mac-mini/README.en.md) or
[ThinkPad](hosts/thinkpad/README.en.md) guide. Review the user profile in
[flake.nix](flake.nix) and the host configuration before using your own hardware.

Run **`make`** in the repository. The menu shows actions for your platform.
Type to search, use the arrows to select and press Enter to run. After an action,
press Enter to return or `q` to quit. Esc closes the list. Without fzf, Make shows help.

![Interactive make menu on macOS with the doctor command selected](docs/images/make-tui.png)

| Task | Command |
|---|---|
| Browse configuration files and preview code | `make config` |
| Check installed tools | `make doctor` |
| Review changed files | `make changes` |
| Evaluate both configurations without building | `make check-all` |
| Build and compare packages with the current system | `make diff` |
| Apply changes | `make mac` on macOS or `make update` on NixOS |
| List generations and check current system size | `make generations` and `make size` |

The menu asks for confirmation before changes. Direct commands skip the prompt.
Use `make update-flake` to update dependencies in `flake.lock`.

## Where to make changes

- [Mac mini](hosts/mac-mini/README.en.md) — Dock, Finder, Homebrew and Ghostty.
- [ThinkPad](hosts/thinkpad/README.en.md) — niri shortcuts, Noctalia panel and hardware.
- [Terminal](docs/fish.en.md) — Fish abbreviations, plugins and Yazi navigation.
- [Architecture](docs/architecture.en.md) — modules and shared user profile.
- [Glossary](docs/glossary.en.md) · [Wallpapers](https://github.com/revaljonathan/wallpapers)
