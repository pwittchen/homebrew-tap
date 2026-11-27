cask "kayet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.15.4"
  sha256 arm:   "ec6bd6a60dd6ff5ffa1c7d25fcad153032ae849d0a62acf2a3833ee239d5ee9e",
         intel: "8a4006a51704b33f443495e92f8e27203256e3b517c8143b11e4cae232bab1ec"

  url "https://github.com/pwittchen/kayet/releases/download/v#{version}/kayet-macos-#{arch}.dmg"
  name "kayet"
  desc "Minimalistic text editor"
  homepage "https://getkayet.app/"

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
