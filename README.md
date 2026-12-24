# chocs-cat/tap

Homebrew formulae from chocs-cat.

| Formula | What it is |
|---|---|
| [`cheztui`](https://github.com/chocs-cat/cheztui) | A TUI for chezmoi: see what drifted, which side changed, and fix it with one key. |
| [`corral-herdr`](https://github.com/chocs-cat/corral) | Round up your projects into [herdr](https://herdr.dev) workspaces, from a TUI or a CLI. |
| [`tack`](https://github.com/chocs-cat/tack) | Deploy agent skills to Claude Code and Codex from one manifest, and audit projects so either agent sees the same instructions, skills and hooks. |

## Trust the tap

Homebrew only loads formulae from third-party taps that you trust. To trust
everything in this one, including formulae added later:

```sh
brew tap chocs-cat/tap
brew trust chocs-cat/tap
```

To trust a single formula instead, install it by its full name, as below.

## Install

```sh
brew install chocs-cat/tap/cheztui
brew install chocs-cat/tap/corral-herdr
brew install chocs-cat/tap/tack
```

## corral

The formula is `corral-herdr` (its PyPI name) because homebrew/core's `corral`
is the Pony package manager. Both install a `corral` binary, so they conflict.

herdr is not a dependency, so installing corral never upgrades a running herdr.
Install it with `brew install herdr`.
