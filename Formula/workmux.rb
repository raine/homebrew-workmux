class Workmux < Formula
  desc "Opinionated workflow tool that orchestrates git worktrees and tmux"
  homepage "https://github.com/raine/workmux"
  version "0.1.287"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/workmux/releases/download/v0.1.287/workmux-darwin-arm64.tar.gz"
      sha256 "91d0dc6b695ceaee5d83b93d50905a08fa64de7e6131b8967bb46b7c253ba18b"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.287/workmux-darwin-amd64.tar.gz"
      sha256 "5f09e6b72c02da926d987bc33c5c4b44630d7755bbb4f475d1c2b87b9b3fdb0a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/workmux/releases/download/v0.1.287/workmux-linux-arm64.tar.gz"
      sha256 "45d8a1449e3c5dfda35c0dc6bf2df2868697769b85343b9dcb2ce7fbb39b60b7"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.287/workmux-linux-amd64.tar.gz"
      sha256 "75905df5cbf22213d61550fc1802dec7f836c5c04fea2db5a7e2d5a8851e4ba2"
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
