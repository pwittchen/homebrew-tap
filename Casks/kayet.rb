cask "kayet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.15.5"
  sha256 arm:   "4ba4311983dd172ace758ab9931ed92608812947c9bdee2a1d059d00bfd262cc",
         intel: "572859d575c705cfa9762825b9af7563511c9f1aab5e34db16409b06726acaf0"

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
