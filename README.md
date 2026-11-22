# furkanmavili/tap

Homebrew casks for my Mac apps.

## Noren

Your notch, put to work: [www.mavili.dev/noren](https://www.mavili.dev/noren).

```sh
brew install --cask furkanmavili/tap/noren
```

Noren updates itself, so `brew upgrade` leaves it alone unless you add `--greedy`. The cask also
puts Noren's `notch` command-line tool on your `PATH`.

`brew uninstall --cask noren` removes the app. Add `--zap` to remove its settings, shelf and
clipboard history too.
