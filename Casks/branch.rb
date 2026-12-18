cask "branch" do
  arch arm: "aarch64", intel: "x64"

  version "0.22.0"
  sha256 arm:   "55d2d594bc2f974e8d2b75cce7a631dbf68b8a28fdbb854e59e7ebeaf56cba28",
         intel: "c0ec1f642d65d61172640d69c27bfe4bb34722259a9f8b5eaecc3b405bf526b4"

  url "https://github.com/paldyn/Branch-releases/releases/download/v#{version}/Branch_#{version}_#{arch}.dmg",
      verified: "github.com/paldyn/Branch-releases/"
  name "Branch"
  desc "Visual Git workspace and desktop client"
  homepage "https://paldyn.com/branch/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Branch.app"

  zap trash: [
    "~/Library/Application Support/com.paldyn.branch",
    "~/Library/Caches/com.paldyn.branch",
    "~/Library/Preferences/com.paldyn.branch.plist",
    "~/Library/Saved Application State/com.paldyn.branch.savedState",
    "~/Library/WebKit/com.paldyn.branch",
  ]
end
