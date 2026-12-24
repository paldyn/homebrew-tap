cask "branch" do
  arch arm: "aarch64", intel: "x64"

  version "0.25.1"
  sha256 arm:   "e56b386059d33269332fe1496d07771f8c8c09513f60b406b4144f875296ad6f",
         intel: "94a470caeba55b809ef7a6df62eeb4bf5ae230fb2b7ba345344428270bbf5199"

  url "https://github.com/paldyn/Branch-releases/releases/download/v#{version}/Branch_#{version}_#{arch}.dmg"
  name "Branch"
  desc "Visual Git workspace and desktop client"
  homepage "https://paldyn.com/branch/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :big_sur

  app "Branch.app"

  zap trash: [
    "~/Library/Application Support/com.paldyn.branch",
    "~/Library/Caches/com.paldyn.branch",
    "~/Library/Preferences/com.paldyn.branch.plist",
    "~/Library/Saved Application State/com.paldyn.branch.savedState",
    "~/Library/WebKit/com.paldyn.branch",
  ]
end
