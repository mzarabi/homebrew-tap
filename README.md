# Homebrew tap

Mac apps by Marcus Zarabi. All need macOS 26 or later.

```sh
brew install --cask mzarabi/tap/cmdtabby
brew install --cask mzarabi/tap/doodad
brew install --cask mzarabi/tap/leadkey
brew install --cask mzarabi/tap/orb      # Apple silicon only
```

Update with `brew upgrade --cask`.

The apps are signed with a self-signed certificate and are **not notarized by Apple**, so Apple has not checked them for malware. Installing clears the macOS quarantine flag so they can open. Install them only if you trust the source.
