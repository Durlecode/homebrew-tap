class RepoObservatoryRemote < Formula
  desc "Decoupled online companion for Repo Observatory: Git remote probing, targeted fetch, and read-only GitLab/GitHub sync"
  homepage "https://github.com/Durlecode/repo-observatory-remote"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "05c9b850fe7e99e860d24120a3803f8a1759b7e06c10b167892ec1432fa03898"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58b8b8406f06711e220284537e17d4ec4a198c0cc1af1d738ba36eb0805a8ad9"
    end
    on_intel do
      url "https://github.com/Durlecode/repo-observatory-remote/releases/download/v#{version}/repo-observatory-remote-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e033c5bcfad3d8c5a5c60fb5195cce4f2987a549c26f01a431b97300d62fda4d"
    end
  end

  def install
    bin.install "repo-observatory-remote"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repo-observatory-remote --version")
  end
end
