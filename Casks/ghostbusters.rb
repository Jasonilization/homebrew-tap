cask "ghostbusters" do
  version "1.0.1"
  sha256 "7b05e994d941aaf1e5714a7686d7b912f246548dd0dac41290f78b202ce98a97"

  url "https://github.com/Jasonilization/Ghostbusters/releases/download/v#{version}/Ghostbusters-#{version}.zip"
  name "Ghostbusters"
  desc "Menu bar cleaner for macOS AppleDouble (._) ghost files and .DS_Store"
  homepage "https://github.com/Jasonilization/Ghostbusters"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Ghostbusters.app"

  zap trash: [
    "~/Library/Application Support/Ghostbusters",
    "~/Library/Preferences/local.ghostbusters.app.plist",
  ]
end
