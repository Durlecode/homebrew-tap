class RepoObservatoryCli < Formula
  desc "Headless read-only Git workspace CLI and MCP stdio server"
  homepage "https://github.com/Durlecode/repo-observatory"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory/releases/download/v#{version}/repo-observatory-cli-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "cb1bc65cb6eb01f05fd6a0ec5510776f10fe256df8ea7803b7d17ead98ac3c99"
    end
  end

  def install
    bin.install "repo-observatory-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repo-observatory-cli --version")
  end
end
