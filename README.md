# Durlecode Homebrew Tap

Official Homebrew tap for [Repo Observatory](https://github.com/Durlecode/repo-observatory) (macOS Apple Silicon).

## Install

### Desktop app + CLI/MCP binary

```bash
brew tap durlecode/tap
brew trust durlecode/tap
brew install --cask durlecode/tap/repo-observatory
xattr -cr "/Applications/Repo Observatory.app"
```

This installs `/Applications/Repo Observatory.app` and links `repo-observatory-cli` into your Homebrew `bin` directory (`PATH`).

### Headless CLI & MCP server only

```bash
brew tap durlecode/tap
brew trust durlecode/tap
brew install durlecode/tap/repo-observatory-cli
```

### Online remote companion (`repo-observatory-remote`)

```bash
brew tap durlecode/tap
brew trust durlecode/tap
brew install durlecode/tap/repo-observatory-remote
```

Decoupled online companion (zero-write `probe`, targeted `fetch --prune`, read-only GitLab/GitHub `sync`, `refresh`, and stdio MCP server) that writes `remote-snapshot.json` for Repo Observatory v0.8.0+ while keeping the desktop app strictly offline.

## Upgrade

```bash
brew upgrade --cask durlecode/tap/repo-observatory
xattr -cr "/Applications/Repo Observatory.app"
# or CLI / remote companion only:
brew upgrade durlecode/tap/repo-observatory-cli
brew upgrade durlecode/tap/repo-observatory-remote
```

## Trust & Gatekeeper note

Release artifacts are built publicly on GitHub Actions from tagged commits and carry GitHub Build Provenance Attestations and `SHA256SUMS.txt`. They are ad-hoc signed and not Apple-notarized yet, so macOS Gatekeeper requires `xattr -cr "/Applications/Repo Observatory.app"` after install or upgrade.
