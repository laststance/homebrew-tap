# Laststance Homebrew tap

## Signed app (recommended)

```
brew install --cask laststance/tap/multi-scale
open /Applications/multi-scale.app
```

The cask installs the Developer ID signed, notarized app and links the `multi-scale` command.

## Source build

```
brew install laststance/tap/multi-scale
open "$(brew --prefix)/opt/multi-scale/libexec/multi-scale.app"
```

The formula builds the tagged source release. Use the cask unless you need to inspect or modify the source build.
