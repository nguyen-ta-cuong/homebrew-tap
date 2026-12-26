cask "littmann" do
  version "0.1.2"
  sha256 "0bbaae1c62dfbebf80a2cad3e9d8c8876615cd5042f3f38773ad674bd63281f0"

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
