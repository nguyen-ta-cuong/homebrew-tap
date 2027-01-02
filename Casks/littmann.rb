cask "littmann" do
  version "0.3.1"
  sha256 "15bd65b6e8ea36e10c45d45b96c94f15c9347ff456f74a3cd9c301a9dce4bbb2"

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
    "~/Library/Caches/Littmann",
    "~/Library/Caches/littmann-ipatool.lock",
    "~/Library/Preferences/dev.littmann.viewer.plist",
    "~/Library/Saved Application State/dev.littmann.viewer.savedState",
  ]
end
