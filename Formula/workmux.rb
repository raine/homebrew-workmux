class Workmux < Formula
  desc "Opinionated workflow tool that orchestrates git worktrees and tmux"
  homepage "https://github.com/raine/workmux"
  version "0.1.283"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/workmux/releases/download/v0.1.283/workmux-darwin-arm64.tar.gz"
      sha256 "8d5c44522ad4b2ab7f70dc953be25e37c91888192eda9e676665be313634c99f"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.283/workmux-darwin-amd64.tar.gz"
      sha256 "48d72a1b484f76118e96337682f802752bfcc5279aaf91a797ad1e5af5b39647"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/workmux/releases/download/v0.1.283/workmux-linux-arm64.tar.gz"
      sha256 "48f2b601d2e97beee74883605591e0410e1deb1b289a789dfca7102bc7ea5263"
    else
      url "https://github.com/raine/workmux/releases/download/v0.1.283/workmux-linux-amd64.tar.gz"
      sha256 "f60d5cd6723f2e1566574605475bec6e132ca79e0feaeff35c2409d53e455477"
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
