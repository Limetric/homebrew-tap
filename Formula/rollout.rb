class Rollout < Formula
  desc "Google Play Console release management CLI and MCP server"
  homepage "https://github.com/Limetric/rollout"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Limetric/rollout/releases/download/v1.0.1/rollout-darwin-arm64"
      sha256 "2980bfe982f5540cfd4063784ef7345ed95df7063362521313267d1fc574400c"
    elsif Hardware::CPU.intel?
      url "https://github.com/Limetric/rollout/releases/download/v1.0.1/rollout-darwin-amd64"
      sha256 "25be19cf21a13a29f5336a2697e1bb38f918bb28560ddfeb3f86d78267022f44"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Limetric/rollout/releases/download/v1.0.1/rollout-linux-arm64"
      sha256 "60eee2054efd3db47fffdddf6836c2e448668719fd488c110ff69f9e39ba0aef"
    elsif Hardware::CPU.intel?
      url "https://github.com/Limetric/rollout/releases/download/v1.0.1/rollout-linux-amd64"
      sha256 "f479cfcf9fc1805873d7763a61c89a5d5ab1b2de184733c469b9fc13b75deb24"
    end
  end

  def install
    binary = Dir["rollout-*"].first
    chmod 0755, binary
    bin.install binary => "rollout"
    generate_completions_from_executable(bin/"rollout", "completion")
  end

  test do
    system "#{bin}/rollout", "version"
  end
end
