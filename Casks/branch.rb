cask "branch" do
  arch arm: "aarch64", intel: "x64"

  version "0.25.0"
  sha256 arm:   "8fbeed5ff1b6cf9e6c0da5ae7569ae8dc106523e82dd36e7db8a9ca2652c5766",
         intel: "70c11bcd3d565de8310e67465bc8368595040b18f97a2ac22db4d06755a7211f"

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
