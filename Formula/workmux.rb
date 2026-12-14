class Workmux < Formula
  desc "Opinionated workflow tool that orchestrates git worktrees and tmux"
  homepage "https://github.com/raine/workmux"
  version "0.1.288"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/workmux/releases/download/v0.1.288/workmux-darwin-arm64.tar.gz"
      sha256 "d10676508b5455ba048694bbbef7ac33d31491679420efd8c590d4041f3bbfdc"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.288/workmux-darwin-amd64.tar.gz"
      sha256 "189f23f6d7a8b7a8fa4025608b753c098d3df7eebf211ab5d87e9b4034db153c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/workmux/releases/download/v0.1.288/workmux-linux-arm64.tar.gz"
      sha256 "0164e29f628387f879218a4c0ba4d43d5006baee7e5bf627d04e6cf3f98e6eb7"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.288/workmux-linux-amd64.tar.gz"
      sha256 "d28596df61c47156c9d0c3a4aff24a0ae6da47e3865be6ba708435ab844b67a2"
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
