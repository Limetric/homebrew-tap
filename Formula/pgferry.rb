class Pgferry < Formula
  desc "Migrate MySQL, MariaDB, SQLite, or MSSQL databases to PostgreSQL"
  homepage "https://www.pgferry.com"
  version "6.1.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Limetric/pgferry/releases/download/v6.1.1/pgferry-darwin-arm64"
      sha256 "1f357720f8acdb120432cc6c0a2f8cb36af5adcb6afddcb8839da734daae1f5f"
    elsif Hardware::CPU.intel?
      url "https://github.com/Limetric/pgferry/releases/download/v6.1.1/pgferry-darwin-amd64"
      sha256 "6fc3355f68a044140a7d860e82bacb6c383683516ceaf880379ca750edff71a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Limetric/pgferry/releases/download/v6.1.1/pgferry-linux-arm64"
      sha256 "8397369ecf0e570d666d6da378d546e09b32546f84df4cc4efcc6c508bdf8e2e"
    elsif Hardware::CPU.intel?
      url "https://github.com/Limetric/pgferry/releases/download/v6.1.1/pgferry-linux-amd64"
      sha256 "e784345d2f4f0224c053109ae780969095636f1c74e331f3b5432ef53c4875c4"
    end
  end

  def install
    binary = Dir["pgferry-*"].first
    chmod 0755, binary
    bin.install binary => "pgferry"
  end

  test do
    system "#{bin}/pgferry", "version"
  end
end
