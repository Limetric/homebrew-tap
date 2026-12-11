class Ads < Formula
  desc "Ad platform management CLI and MCP server"
  homepage "https://github.com/Limetric/goads"
  version "1.4.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Limetric/goads/releases/download/v1.4.0/ads-darwin-arm64"
      sha256 "dcae8beba5a521be4466852d3c9745c69a5818cc7cddfe76cee31bb159a1d7a8"
    elsif Hardware::CPU.intel?
      url "https://github.com/Limetric/goads/releases/download/v1.4.0/ads-darwin-amd64"
      sha256 "1e0b5ba1ae2754e8c5d65e307903eaaf2c4f3538dba907c1b47b00db9bafd1e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Limetric/goads/releases/download/v1.4.0/ads-linux-arm64"
      sha256 "7593440a5a18d3e135d22365a25d96b0f9cd804a28b6856575f66b36e646a1b2"
    elsif Hardware::CPU.intel?
      url "https://github.com/Limetric/goads/releases/download/v1.4.0/ads-linux-amd64"
      sha256 "1e113ed3d8efcafe68487dd04dcfe7c87bbb73f41733379669ae2e87dce8fca1"
    end
  end

  def install
    binary = Dir["ads-*"].first
    chmod 0755, binary
    bin.install binary => "ads"
    generate_completions_from_executable(bin/"ads", "completion")
  end

  test do
    system "#{bin}/ads", "version"
  end
end
