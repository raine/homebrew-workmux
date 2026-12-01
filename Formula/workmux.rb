class Workmux < Formula
  desc "Opinionated workflow tool that orchestrates git worktrees and tmux"
  homepage "https://github.com/raine/workmux"
  version "0.1.286"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/workmux/releases/download/v0.1.286/workmux-darwin-arm64.tar.gz"
      sha256 "8addb1ee318ab03c857bcecb95cb6dc2144e6e166de63bb79ceedbf800f17487"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.286/workmux-darwin-amd64.tar.gz"
      sha256 "eeb20798301b586c0103605a4aaa07c437fadc80c11d3accd4658616eefafd84"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/workmux/releases/download/v0.1.286/workmux-linux-arm64.tar.gz"
      sha256 "cfb38acc1e4c9f419008a0ddf66133c53e655e57caac10d54e244492f81b17e5"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.286/workmux-linux-amd64.tar.gz"
      sha256 "6a71b06c65b90069eaaac55927ab9f65f3709bf339cfe05a9df60ee3a476940f"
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
