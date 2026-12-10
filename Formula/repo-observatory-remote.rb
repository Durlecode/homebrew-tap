class RepoObservatoryRemote < Formula
  desc "Decoupled online companion for Repo Observatory: Git remote probing, targeted fetch, and read-only GitLab/GitHub sync"
  homepage "https://github.com/Durlecode/repo-observatory-remote"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d9c7d36b512284b52c9791e847113fe070b27b947c10d0efbee01e13355a25fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "16ef25a8ca5f533b9d5e6149eae566a44bde29942064d2095f4e4e70c6d90bbd"
    end
    on_intel do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19e855efb8fb96fa42617a41366f4c7037aa057337dbfa6c56c507a021b97ce8"
    end
  end

  def install
    bin.install "repo-observatory-remote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repo-observatory-remote --version")
  end
end
