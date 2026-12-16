class RepoObservatoryRemote < Formula
  desc "Decoupled online companion for Repo Observatory: Git remote probing, targeted fetch, and read-only GitLab/GitHub sync"
  homepage "https://github.com/Durlecode/repo-observatory-remote"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "38bba956af56db659cef74aee6c734e95a2f41a16dbc0eafdef4546392816827"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "60cf28e0dc3bf2c43f766143cecde8564af18110d4eff7157653888577fadcf0"
    end
    on_intel do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b41590be5d7954957837ef229d4c9b8c1cedd48eac37d4b8d5d83534b7b2d50"
    end
  end

  def install
    bin.install "repo-observatory-remote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repo-observatory-remote --version")
  end
end
