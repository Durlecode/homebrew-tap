class RepoObservatoryCli < Formula
  desc "Headless read-only Git workspace CLI and MCP stdio server"
  homepage "https://github.com/Durlecode/repo-observatory"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory/releases/download/v#{version}/repo-observatory-cli-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "6aa20a7f74e49333f1835c959fd12041ec19797d12eb67fc240ffe59759289e0"
    end
  end

  def install
    bin.install "repo-observatory-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repo-observatory-cli --version")
  end
end
