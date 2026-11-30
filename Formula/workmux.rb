class Workmux < Formula
  desc "Opinionated workflow tool that orchestrates git worktrees and tmux"
  homepage "https://github.com/raine/workmux"
  version "0.1.285"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/workmux/releases/download/v0.1.285/workmux-darwin-arm64.tar.gz"
      sha256 "3fc65485dd260c1f898d17cb524cb9c47fd392cc9ceb54ca3a9c2eba92c285e5"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.285/workmux-darwin-amd64.tar.gz"
      sha256 "ee74bd4c0311c4a0571751ea1d2fb2ca8adbd2aafb44c90074bab2b55b9fd11e"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/workmux/releases/download/v0.1.285/workmux-linux-arm64.tar.gz"
      sha256 "a477c1e45084c9f03e3030e62007c3823048eb93f8ca8c5b27931db0c69db7ab"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.285/workmux-linux-amd64.tar.gz"
      sha256 "ce5370950ac103ae081a4d36281ddabefdc6724c602116219c2853d0627e0eb5"
    end
  end

  def install
    bin.install "workmux"
    generate_completions_from_executable(bin/"workmux", "completions")
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/workmux --version")
  end
end
