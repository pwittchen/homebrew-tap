cask "horin" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.2"
  sha256 arm:   "449946c9dcc6604efd65b83a08876632fcdc0c8cefacc12da640396731707063",
         intel: "17a8b30cea82bac1b35851f5a0da653cb04c0c64c94b7bcc0e69906346ef6ac4"

  url "https://github.com/pwittchen/horin/releases/download/v#{version}/horin-macos-#{arch}.dmg"
  name "horin"
  desc "Minimalistic calendar"
  homepage "https://github.com/pwittchen/horin"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "horin.app"
  binary "#{appdir}/horin.app/Contents/MacOS/horin"

  zap trash: [
    "~/.horin",
    "~/Library/Caches/com.github.pwittchen.horin",
    "~/Library/Caches/horin",
    "~/Library/Preferences/com.github.pwittchen.horin.plist",
    "~/Library/WebKit/com.github.pwittchen.horin",
  ]
end
