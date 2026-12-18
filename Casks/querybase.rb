cask "querybase" do
  arch arm: "arm64", intel: "x64"

  version "0.10.2"
  sha256 arm:   "77561ada389fb0e500b1b11ef2056402be659c3b16225db47302142ea6c9a3f4",
         intel: "8885537ca5713bf9b11acaf6a4a8c6137f23a0eceeeec05d4815f1e9720e1f4d"

  url "https://github.com/paldyn/QueryBase-releases/releases/download/v#{version}/QueryBase-#{version}-mac-#{arch}.dmg"
  name "QueryBase"
  desc "Desktop database client and SQL workspace"
  homepage "https://paldyn.com/querybase/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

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
