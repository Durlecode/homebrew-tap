class RepoObservatoryCli < Formula
  desc "Headless read-only Git workspace CLI and MCP stdio server"
  homepage "https://github.com/Durlecode/repo-observatory"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory/releases/download/v#{version}/repo-observatory-cli-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "676a74abd5d76656a348c97d16670e777ab415f1dfd5f13c595b663b67e2c283"
    end
  end

  def install
    bin.install "repo-observatory-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repo-observatory-cli --version")
  end
end
