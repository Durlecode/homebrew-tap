cask "repo-observatory" do
  arch arm: "aarch64"

  version "0.5.0"
  sha256 "f05434994d0515850e48da8194cfc02dada06ecc8b9bcb2ba5db917fe8a5d253"

  url "https://github.com/Durlecode/repo-observatory/releases/download/v#{version}/Repo-Observatory-#{version}-#{arch}-apple-darwin.dmg"
  name "Repo Observatory"
  desc "Native, read-only macOS radar, CLI, and MCP server for local Git workspaces"
  homepage "https://github.com/Durlecode/repo-observatory"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Repo Observatory.app"
  binary "#{appdir}/Repo Observatory.app/Contents/MacOS/repo-observatory-cli"

  zap trash: [
    "~/Library/Application Support/dev.durlecode.repo-observatory",
    "~/Library/Caches/dev.durlecode.repo-observatory",
    "~/Library/Preferences/dev.durlecode.repo-observatory.plist",
  ]

  caveats <<~EOS
    Repo Observatory is currently ad-hoc signed and not Apple-notarized.
    To clear macOS Gatekeeper quarantine after install or upgrade:
      xattr -cr "/Applications/Repo Observatory.app"

    Build provenance is published with each GitHub Release via GitHub Actions.
  EOS
end
