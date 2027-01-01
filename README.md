# bramvanoploo/homebrew-sandbox-it

Homebrew tap for [Sandbox-It](https://github.com/bramvanoploo/sandbox-it) — run desktop apps and AI agents inside OS sandbox profiles.

## Install

```sh
brew tap bramvanoploo/sandbox-it
brew install --cask sandbox-it
```

Homebrew 6 requires explicit trust for non-official taps. The fully-qualified
install (`brew install --cask bramvanoploo/sandbox-it/sandbox-it`) trusts just
this cask; for a short-name install, trust it first:

```sh
brew trust --cask bramvanoploo/sandbox-it/sandbox-it
```

Releases are not notarized; Homebrew installs do not set the quarantine
attribute, so no extra step is needed. `Casks/sandbox-it.rb` is updated
automatically on each release (version + sha256).
