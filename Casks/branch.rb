cask "branch" do
  arch arm: "aarch64", intel: "x64"

  version "0.24.0"
  sha256 arm:   "eff75f944a8f50dc81c2624fd8fdffaedabc5fbb62dfb681d41a7cf80efd7297",
         intel: "2a54447330c9246618f8b91f43a1a799bbd2ac23cf0fa20a42982c09f5bad902"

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
