cask "querybase" do
  arch arm: "arm64", intel: "x64"

  version "0.11.0"
  sha256 arm:   "57ebcd9bc6abeb5afcc3e828def4ee0d288272f5d9a9782f0e2197f116cd42ad",
         intel: "66369d55e770da7fe2158551371c6eded3ae241917f0a5670fa8b69c13e7e4a4"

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
