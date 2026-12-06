# AGENTS.md — homebrew-tap

- Default branch: `main`.
- Keep Casks in `Casks/` and Formulae in `Formula/`.
- Every version bump must match the exact `SHA256SUMS.txt` published by GitHub Actions on the corresponding `Durlecode/repo-observatory` GitHub Release.
- Never hardcode personal paths, tokens, or unverified checksums.
- Validate Ruby syntax (`ruby -c Casks/*.rb Formula/*.rb`) before committing.
