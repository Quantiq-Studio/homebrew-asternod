# Asternod for Git — official Homebrew tap

Free, open-source native macOS Git client by Quantiq Studio.

## Install from source with Homebrew

Requires macOS 14+ and Xcode 15 or newer.

```sh
brew tap quantiq-studio/asternod
brew trust --formula quantiq-studio/asternod/asternod-source
brew install --formula quantiq-studio/asternod/asternod-source
asternod
```

Upgrade: `brew upgrade --formula quantiq-studio/asternod/asternod-source`.

The formula builds the verified source locally, without downloading a precompiled app. A Developer ID-signed notarized cask will be offered separately once available. No Mac App Store distribution.

[Asternod source, issues and releases](https://github.com/Quantiq-Studio/asternod).
