# yudanmao123/tap
Unofficial Homebrew tap for AIRI

## How to use

```bash
# Add the tap
brew tap yudanmao123/tap

# Install AIRI
brew install --cask airi
```

## Caveats

If you receive a "damaged" or "can't be opened" error after installation, run:
```bash
sudo xattr -c '/Applications/AIRI.app'
```

This is because the application is not yet notarized by Apple.
