cask "kayet" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.17.2"
  sha256 arm:   "4f63c83f6937d92b7a10d603433aedf0d26c4a6f6cca4a64a2e27d50e9566f80",
         intel: "ba667edf5ae6ece169dd16ae14e1a5912ebaa567ebca9597e0ba23754ea1bd05"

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
