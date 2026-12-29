cask "kayet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.17.3"
  sha256 arm:   "20d834b3f1fbb6a9f068b825f91779309cdb4d4d3293bbdd2ccf49433059e217",
         intel: "a60b72b2853914d2b6a134fefc9921e12eb4011c7a0d6264b8a56b26d8fa9372"

  url "https://github.com/pwittchen/kayet/releases/download/v#{version}/kayet-macos-#{arch}.dmg"
  name "kayet"
  desc "Minimalistic text editor"
  homepage "https://wittchen.io/p/kayet/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "kayet.app"
  binary "#{appdir}/kayet.app/Contents/Resources/kayet"

  # ~/.kayet itself stays: the default workspace, with the user's notes, lives there.
  zap trash: [
    "~/.kayet/cache",
    "~/Library/Caches/com.github.pwittchen.kayet",
    "~/Library/Preferences/com.github.pwittchen.kayet.plist",
    "~/Library/WebKit/com.github.pwittchen.kayet",
  ]
end
