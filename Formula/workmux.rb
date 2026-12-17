class Workmux < Formula
  desc "Opinionated workflow tool that orchestrates git worktrees and tmux"
  homepage "https://github.com/raine/workmux"
  version "0.1.289"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/workmux/releases/download/v0.1.289/workmux-darwin-arm64.tar.gz"
      sha256 "ada3ef4befb6684cc35c1bc906b83c7bf297b8a2c0354a392beca7b5458f9760"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.289/workmux-darwin-amd64.tar.gz"
      sha256 "1162b6d53ed105eae03c302fb11d9098aa6533777f67cbe6a5d77b7b2ae025a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/workmux/releases/download/v0.1.289/workmux-linux-arm64.tar.gz"
      sha256 "420ffd84d644bfccc7d971285d71f0103caa415c00794ab596199a105315bdec"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.289/workmux-linux-amd64.tar.gz"
      sha256 "dfe539f238b92a98ba882129697dd60870ae406f8f17217be39e483be6c4495e"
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
