cask "aictl-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.51.1"
  sha256 arm:   "b4e59e3530e28cb9ef20f60185583eb0b6e521127eb1321aa5b8dd6fb616cdc8",
         intel: "3a2876936abe9f9a0fe8cd57b256af7a4ec1791caa815b7df11597843e309578"

  on_arm do
    depends_on macos: :sonoma
  end
  on_intel do
    depends_on macos: :ventura
  end

  url "https://github.com/pwittchen/aictl/releases/download/v#{version}/aictl-desktop-darwin-#{arch}.dmg",
      verified: "github.com/pwittchen/aictl/"
  name "aictl"
  desc "AI agent for the desktop"
  homepage "https://wittchen.io/p/aictl/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "aictl.app"

  # ~/.aictl stays: the aictl command shares it, and it holds the config, keys,
  # sessions and the default workspace with the user's files.
  zap trash: [
    "~/Library/Application Support/com.piotrwittchen.aictl",
    "~/Library/Caches/aictl-desktop",
    "~/Library/Caches/com.piotrwittchen.aictl",
    "~/Library/Preferences/com.piotrwittchen.aictl.plist",
    "~/Library/WebKit/aictl-desktop",
    "~/Library/WebKit/com.piotrwittchen.aictl",
  ]
end
