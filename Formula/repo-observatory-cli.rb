class RepoObservatoryCli < Formula
  desc "Headless read-only Git workspace CLI and MCP stdio server"
  homepage "https://github.com/Durlecode/repo-observatory"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory/releases/download/v#{version}/repo-observatory-cli-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "22e64077b8fb77798bb6589c481c5e02af1e0eed8ea574c8663850f15d5bb8ad"
    end
  end

  def install
    bin.install "repo-observatory-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repo-observatory-cli --version")
  end
end
