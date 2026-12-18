cask "branch" do
  arch arm: "aarch64", intel: "x64"

  version "0.23.0"
  sha256 arm:   "4c36f0fa5649719c8bdc386136fba3d5f588eb398718674ba3f045083d0ee17a",
         intel: "955c270ce73fae4302e896584d5dbc348aa26bb31a014f2449f449c0e35b8af1"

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
