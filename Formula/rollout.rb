class Rollout < Formula
  desc "Google Play Console release management CLI and MCP server"
  homepage "https://github.com/Limetric/rollout"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Limetric/rollout/releases/download/v1.1.0/rollout-darwin-arm64"
      sha256 "530e65ee3679d044bdccf912387df949d91c391700905bb1088aef3e720ab796"
    elsif Hardware::CPU.intel?
      url "https://github.com/Limetric/rollout/releases/download/v1.1.0/rollout-darwin-amd64"
      sha256 "42eb6056c31782f1a68ff2a69fcf0c01dc56630f03634f3b240c93af9f87252f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Limetric/rollout/releases/download/v1.1.0/rollout-linux-arm64"
      sha256 "d5832db7e61e107e26e9ff3f89f3ee1c9996c312da480e4efad9c2c05850afe9"
    elsif Hardware::CPU.intel?
      url "https://github.com/Limetric/rollout/releases/download/v1.1.0/rollout-linux-amd64"
      sha256 "396d75234a890bd65d7687626bde6fd59adc5bc1135330f31bf697a1e361fdd4"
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
