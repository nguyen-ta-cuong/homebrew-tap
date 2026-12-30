cask "littmann" do
  version "0.2.0"
  sha256 "7dac163f0406ad5029624e77a353d1a63e871c1d0751e3b918b0beb26384559e"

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
