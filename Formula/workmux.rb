class Workmux < Formula
  desc "Opinionated workflow tool that orchestrates git worktrees and tmux"
  homepage "https://github.com/raine/workmux"
  version "0.1.284"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/workmux/releases/download/v0.1.284/workmux-darwin-arm64.tar.gz"
      sha256 "8812e8f283d36231f6acf0892035e80074c2fb2c201878c640503bb69d997587"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.284/workmux-darwin-amd64.tar.gz"
      sha256 "27ab6cdb06126570c61ee96f0291b2d7b7f1d8206f4f76acf7def8cfca0a855a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/workmux/releases/download/v0.1.284/workmux-linux-arm64.tar.gz"
      sha256 "2728b0deea1f019aeabb496935210c82418b760bdec6df9d3db8934d640c0822"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.284/workmux-linux-amd64.tar.gz"
      sha256 "71107f9dad181ba2bfff6367cbd396295599efaf29ece704b3ea34788a2603c9"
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
