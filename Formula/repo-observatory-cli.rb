class RepoObservatoryCli < Formula
  desc "Headless read-only Git workspace CLI and MCP stdio server"
  homepage "https://github.com/Durlecode/repo-observatory"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory/releases/download/v#{version}/repo-observatory-cli-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b59f418030043e36c7c7a263bc47c4896621bae136ad7b1ecb7b106b18964eb8"
    end
  end

  def install
    bin.install "repo-observatory-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repo-observatory-cli --version")
  end
end
