# Homebrew tap for Littmann

[Littmann](https://littmann.dev/) is a native Mac app that shows what makes your iOS app big, and what can safely go.

```sh
brew tap nguyen-ta-cuong/tap
brew trust nguyen-ta-cuong/tap
brew install --cask littmann
```

This installs `Littmann.app` and the command `littmann`, for Macs with Apple silicon and macOS 15 or later. Homebrew only loads casks from a tap like this one after you have trusted it, which the second line does.

`brew upgrade` brings new versions. The app itself never looks for them, because it has no network code.
