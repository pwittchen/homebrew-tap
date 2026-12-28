cask "aictl-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.51.0"
  sha256 arm:   "14836a5565ac5ac83543577b1cd25f63bc04920e6cc3efbcf236149fc74068d6",
         intel: "2ff747382ad521a6dc19bb5eea3d65dc5b7eeb02d9959462baffd02262cb4ebf"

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
