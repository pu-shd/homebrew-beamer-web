# Homebrew tap for Beamer Web

[Beamer Web](https://github.com/pu-shd/beamer-web) turns a compiled Beamer PDF and its movies into one offline HTML presentation. It runs on macOS.

```sh
brew install pu-shd/beamer-web/beamer-web
beamer-web talk.pdf
```

Update with `brew upgrade beamer-web` and remove with `brew uninstall beamer-web`.

To install without Homebrew, see the [one-line installer](https://github.com/pu-shd/beamer-web#command-line).

## Maintainers

Do not edit `Formula/beamer-web.rb` by hand. In the beamer-web repository, run `make cli` at the release tag. Then copy `build/cli/beamer-web.rb` here. It pins the release tarball by its SHA-256 checksum.
