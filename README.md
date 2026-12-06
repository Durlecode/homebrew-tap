# Durlecode Homebrew Tap

Official Homebrew tap for [Repo Observatory](https://github.com/Durlecode/repo-observatory) (macOS Apple Silicon).

## Install

### Desktop app + CLI/MCP binary

```bash
brew install --cask --no-quarantine durlecode/tap/repo-observatory
```

This installs `/Applications/Repo Observatory.app` and links `repo-observatory-cli` into your Homebrew `bin` directory (`PATH`).

### Headless CLI & MCP server only

```bash
brew install durlecode/tap/repo-observatory-cli
```

## Upgrade

```bash
brew upgrade --cask --no-quarantine durlecode/tap/repo-observatory
# or CLI only:
brew upgrade durlecode/tap/repo-observatory-cli
```

## Trust & Gatekeeper note

Release artifacts are built publicly on GitHub Actions from tagged commits and carry GitHub Build Provenance Attestations and `SHA256SUMS.txt`. They are ad-hoc signed and not Apple-notarized yet, which is why `--no-quarantine` is shown above. If you omit it and macOS blocks the first launch:

```bash
xattr -cr "/Applications/Repo Observatory.app"
```
