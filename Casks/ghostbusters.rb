cask "ghostbusters" do
  version "1.0.0"
  sha256 "b5fbd4a1d7befd9448434e0296bbe4b1343098a6c1a01b66bccc73d75d35a2ca"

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
