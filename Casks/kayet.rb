cask "kayet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.17.1"
  sha256 arm:   "7cfef37a84e64f8d1cf35f0fb93c406eba3d57a34b659901b9f2a28c145a0941",
         intel: "28db1950b6d660c132d270b3ad6886eaf57121db40dd32892816df7453714411"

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
