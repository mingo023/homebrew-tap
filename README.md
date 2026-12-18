# Homebrew tap for Zoes

```sh
brew install --cask mingo023/tap/zoes
```

This installs [Zoes](https://zoes.dev) into `/Applications` and puts the `zoes` command on your `PATH`. Using the full name also trusts this cask, which Homebrew 6 requires for a tap outside Homebrew. The app updates itself; `brew upgrade` leaves it alone unless you pass `--greedy`.

If Zoes is already in Applications, add `--force` to replace it. Your projects and settings in `~/.zoes` stay.

On an Intel Mac, if you already clicked **Install** under **Command line tool** in Zoes's settings, brew stops because `/usr/local/bin/zoes` exists. Run `sudo rm /usr/local/bin/zoes` first.

`brew uninstall --cask zoes` removes the app. `--zap` also deletes `~/.zoes`, which holds your projects, settings and Zoes worktrees.

A workflow moves the cask to each new Zoes release within about an hour.
