cask "cloudmount" do
  version "1.27.0"
  sha256 "fbff02952ce17b6f6609d1eeafadbd7acb12fa6c96c9205f53be49e77d0c54b7"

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
