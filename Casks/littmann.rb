cask "littmann" do
  version "0.1.0"
  sha256 "051a3bc3581a23d333f444083d6ea0338e1e914408cb883f21d80d4ba7ca02a0"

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
