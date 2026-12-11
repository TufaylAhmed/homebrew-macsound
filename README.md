# MacSound

Homebrew cask for [MacSound](https://tufaylahmed.com/macsound/), a per-app volume mixer for macOS.

```sh
brew install --cask tufaylahmed/macsound/macsound
```

Homebrew asks you to trust this tap the first time.

The cask downloads the official zip from [GitHub releases](https://github.com/TufaylAhmed/MacSound/releases). It does not build from source.

Requires macOS 14.4 or later, on Apple silicon. The published build is signed ad hoc, so the cask removes the quarantine flag after install. macOS may still ask for System Audio Recording the first time a slider moves.
