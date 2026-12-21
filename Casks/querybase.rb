cask "querybase" do
  arch arm: "arm64", intel: "x64"

  version "0.11.1"
  sha256 arm:   "a55062111353d64068c554bb10e0f74a14e5d892526a3389116b6b10c3bbd317",
         intel: "b819a2e6b16b37cd75d94645e9a8a296e82c565452cb9ddef40d8472ec3cff06"

  url "https://github.com/paldyn/QueryBase-releases/releases/download/v#{version}/QueryBase-#{version}-mac-#{arch}.dmg"
  name "QueryBase"
  desc "Desktop database client and SQL workspace"
  homepage "https://paldyn.com/querybase/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "QueryBase.app"

  zap trash: [
    "~/Library/Application Support/QueryBase",
    "~/Library/Caches/com.paldyn.querybase",
    "~/Library/Caches/com.paldyn.querybase.ShipIt",
    "~/Library/Caches/querybase-updater",
    "~/Library/HTTPStorages/com.paldyn.querybase",
    "~/Library/Preferences/com.paldyn.querybase.plist",
    "~/Library/Saved Application State/com.paldyn.querybase.savedState",
  ]
end
