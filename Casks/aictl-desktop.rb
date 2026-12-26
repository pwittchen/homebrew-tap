cask "aictl-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.50.0"
  sha256 arm:   "c8a706837b5c0a621fc55435238d49e73520dacf53bce0711b483843ca66a7ee",
         intel: "60dbdd590ebe737b7ba0eeb059f095ca6535a66e8e754ab31ca44f6d0b5c6a2b"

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
  homepage "https://aictl.app/"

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
