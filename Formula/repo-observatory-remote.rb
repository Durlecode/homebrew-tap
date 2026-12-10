class RepoObservatoryRemote < Formula
  desc "Decoupled online companion for Repo Observatory: Git remote probing, targeted fetch, and read-only GitLab/GitHub sync"
  homepage "https://github.com/Durlecode/repo-observatory-remote"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0f3bb3097c9a422b7b146ee4e2d61bc7a909f44fbc1c758a56c90276bc24b81f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65c39be7474a5ca4169e8f098a463e1fea5698ecdb9bd73c98a7313e64af9244"
    end
    on_intel do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f65006743273a2e024da38f8a608f0ad898026586aaf884dff16d6ec0bc98059"
    end
  end

  def install
    bin.install "repo-observatory-remote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repo-observatory-remote --version")
  end
end
