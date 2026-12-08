cask "repo-observatory" do
  arch arm: "aarch64"

  version "0.8.0"
  sha256 "37b54872cee1843d41a13137123a1fe71dc2c4b8f35bfe82e55d0c8cb758d7f6"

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
