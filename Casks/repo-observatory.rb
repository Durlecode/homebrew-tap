cask "repo-observatory" do
  arch arm: "aarch64"

  version "0.2.0"
  sha256 "38d30fbba5a04164c9ad31ca1108d511101e79caee05c73515c5352aeab47f39"

  url "https://github.com/Durlecode/repo-observatory/releases/download/v#{version}/Repo-Observatory-#{version}-#{arch}-apple-darwin.dmg"
  name "Repo Observatory"
  desc "Native, read-only macOS radar, CLI, and MCP server for local Git workspaces"
  homepage "https://github.com/Durlecode/repo-observatory"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Repo Observatory.app"
  binary "#{appdir}/Repo Observatory.app/Contents/MacOS/repo-observatory-cli"

  zap trash: [
    "~/Library/Application Support/dev.durlecode.repo-observatory",
    "~/Library/Caches/dev.durlecode.repo-observatory",
    "~/Library/Preferences/dev.durlecode.repo-observatory.plist",
  ]

  caveats <<~EOS
    Repo Observatory is currently ad-hoc signed and not Apple-notarized.
    If you installed without `--no-quarantine` and macOS blocks the first launch:
      xattr -cr "/Applications/Repo Observatory.app"

    Build provenance is published with each GitHub Release via GitHub Actions.
  EOS
end
