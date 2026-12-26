cask "littmann" do
  version "0.1.1"
  sha256 "b8840b9fd80a2eeddc8fd41a5f6b5de0821effdf551c3729767f00edd9540f45"

  url "https://littmann.dev/download/#{version}/littmann.dmg"
  name "Littmann"
  desc "Finds what makes iOS apps big and what can safely go"
  homepage "https://littmann.dev/"

  livecheck do
    url "https://littmann.dev/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Littmann.app"
  binary "Command Line/littmann"

  zap trash: [
    "~/Library/Application Support/Littmann",
    "~/Library/Preferences/dev.littmann.viewer.plist",
    "~/Library/Saved Application State/dev.littmann.viewer.savedState",
  ]
end
