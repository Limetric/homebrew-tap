cask "cloudmount" do
  version "1.26.0"
  sha256 "be332009757cfceef380f89ed933856abd1dcdc0fb6a4af06296eac1c1aefd73"

  url "https://github.com/Limetric/homebrew-tap/releases/download/cloudmount-v#{version}/CloudMount-#{version}-macOS-arm64.dmg"
  name "CloudMount"
  desc "Access cloud storage as drives in Finder"
  homepage "https://www.cloudmount.app/"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "CloudMount.app"

  uninstall quit: "app.cloudmount"

  uninstall_postflight_steps do
    # Homebrew has removed the old bundle. Stop its running processes without
    # changing the user's Service Management registration on upgrade.
    %w[app.cloudmount.engine app.cloudmount.tasks].each do |label|
      run "/bin/launchctl",
          args: ["kill", "SIGTERM", "gui/#{Process.uid}/#{label}"],
          must_succeed: false,
          print_stderr: false
    end
  end
end
