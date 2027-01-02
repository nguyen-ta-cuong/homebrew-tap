cask "littmann" do
  version "0.3.0"
  sha256 "9038a77f490869163752d6a2b7fb1aa8b8d5d28415c951d8aace9f499ea9e5e0"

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
