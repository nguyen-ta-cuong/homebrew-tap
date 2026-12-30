cask "littmann" do
  version "0.2.1"
  sha256 "8eabf9da165a0f93f4c1171d8edb9da0b0dbb31af8c4a6a1742aa9b66ac0c8fb"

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

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Littmann.app"
  binary "#{appdir}/Littmann.app/Contents/Helpers/littmann"

  zap trash: [
    "~/Library/Application Support/Littmann",
    "~/Library/Preferences/dev.littmann.viewer.plist",
    "~/Library/Saved Application State/dev.littmann.viewer.savedState",
  ]
end
